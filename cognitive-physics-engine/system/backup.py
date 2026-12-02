"""Backup and restore check. Standard library + git; encryption with `age` if a recipient is given.

  python3 system/backup.py create  --dest /media/BACKUP/cpe-<date> [--age-recipient age1...]
  python3 system/backup.py verify  --backup /media/BACKUP/cpe-<date> --restore-to /tmp/restore-<date> [--age-identity key.txt]

create:
  1. scans everything it will copy for secrets (API keys, tokens, private keys, passwords in config);
     on a hit nothing is written;
  2. repo.bundle = git bundle of all branches (code, frozen files, system log, snapshots);
  3. local.tar = what git does not hold: data/ (ledger, raw answers), config.toml; encrypted to
     local.tar.age when --age-recipient is given, otherwise written plain and marked unencrypted;
  4. MANIFEST.json = sha256 of every original file included, the bundle and the tar.
verify:
  restores into an empty folder (git clone of the bundle + extract the tar), compares every file's
  sha256 with MANIFEST.json, then runs restore_check.py inside the restored copy.
Secrets belong in environment variables; this script refuses to back them up rather than encrypting them.
"""
import argparse, hashlib, io, json, os, re, shutil, subprocess, sys, tarfile, time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
REPO = os.path.dirname(ROOT)
LOCAL = ["data", "config.toml"]
SECRET = [re.compile(p) for p in (r"sk-[A-Za-z0-9_-]{20,}", r"ghp_[A-Za-z0-9]{30,}", r"github_pat_[A-Za-z0-9_]{30,}",
                                  r"AKIA[0-9A-Z]{16}", r"-----BEGIN [A-Z ]*PRIVATE KEY-----", r"xox[bpas]-[A-Za-z0-9-]{10,}",
                                  r"AGE-SECRET-KEY-1[0-9A-Z]{50,}",
                                  r"(?im)^\s*(api_key|token|password|secret)\s*=\s*\"[^\"]{6,}\"")]


def sha(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for b in iter(lambda: f.read(1 << 20), b""):
            h.update(b)
    return h.hexdigest()


def local_files(root=ROOT):
    out = []
    for name in LOCAL:
        p = os.path.join(root, name)
        if os.path.isfile(p):
            out.append(p)
        elif os.path.isdir(p):
            for d, _, fs in os.walk(p):
                out += [os.path.join(d, f) for f in fs]
    return sorted(out)


def tracked_files(repo=REPO):
    r = subprocess.run(["git", "-C", repo, "ls-files", "-z"], capture_output=True, text=True, check=True)
    return sorted(os.path.join(repo, f) for f in r.stdout.split("\0") if f)


def scan(paths):
    hits = []
    for p in paths:
        try:
            text = open(p, encoding="utf-8", errors="ignore").read()
        except OSError:
            continue
        for rx in SECRET:
            if rx.search(text):
                hits.append((os.path.relpath(p, REPO), rx.pattern[:30]))
    return hits


def create(dest, recipient=None):
    if os.path.exists(dest) and os.listdir(dest):
        sys.exit(f"{dest} is not empty")
    loc, trk = local_files(), tracked_files()
    hits = scan(loc + trk)
    if hits:
        sys.exit(f"possible secrets, nothing written: {hits}")
    os.makedirs(dest, exist_ok=True)
    bundle = os.path.join(dest, "repo.bundle")
    subprocess.run(["git", "-C", REPO, "bundle", "create", bundle, "--all"], check=True, capture_output=True)
    buf = io.BytesIO()
    with tarfile.open(fileobj=buf, mode="w") as t:
        for p in loc:
            t.add(p, arcname=os.path.relpath(p, ROOT))
    if recipient:
        tar = os.path.join(dest, "local.tar.age")
        subprocess.run(["age", "-r", recipient, "-o", tar], input=buf.getvalue(), check=True)
    else:
        tar = os.path.join(dest, "local.tar")
        open(tar, "wb").write(buf.getvalue())
    man = dict(created=time.strftime("%Y-%m-%dT%H:%M:%S"),
               head=subprocess.run(["git", "-C", REPO, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip(),
               encrypted=bool(recipient), bundle_sha256=sha(bundle), tar=os.path.basename(tar), tar_sha256=sha(tar),
               tracked={os.path.relpath(p, REPO): sha(p) for p in trk if os.path.isfile(p)},
               local={os.path.relpath(p, ROOT): sha(p) for p in loc})
    json.dump(man, open(os.path.join(dest, "MANIFEST.json"), "w"), indent=1)
    print(json.dumps(dict(dest=dest, files_tracked=len(man["tracked"]), files_local=len(man["local"]),
                          encrypted=man["encrypted"], bundle_sha256=man["bundle_sha256"][:16]), indent=1))
    return man


def verify(backup, restore_to, identity=None):
    man = json.load(open(os.path.join(backup, "MANIFEST.json")))
    if os.path.exists(restore_to) and os.listdir(restore_to):
        sys.exit(f"{restore_to} is not empty")
    problems = []
    if sha(os.path.join(backup, "repo.bundle")) != man["bundle_sha256"]:
        problems.append("bundle checksum differs")
    if sha(os.path.join(backup, man["tar"])) != man["tar_sha256"]:
        problems.append("tar checksum differs")
    branch = subprocess.run(["git", "-C", REPO, "rev-parse", "--abbrev-ref", "HEAD"], capture_output=True, text=True).stdout.strip()
    subprocess.run(["git", "clone", "-q", "-b", branch, os.path.join(backup, "repo.bundle"), restore_to],
                   check=True, capture_output=True)
    proj = os.path.join(restore_to, os.path.basename(ROOT))
    raw = open(os.path.join(backup, man["tar"]), "rb").read()
    if man["encrypted"]:
        if not identity:
            sys.exit("encrypted backup: --age-identity is required")
        raw = subprocess.run(["age", "-d", "-i", identity], input=raw, capture_output=True, check=True).stdout
    with tarfile.open(fileobj=io.BytesIO(raw)) as t:
        t.extractall(proj, filter="data")
    head = subprocess.run(["git", "-C", restore_to, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
    if head != man["head"]:
        problems.append(f"restored HEAD {head[:8]} != backed-up HEAD {man['head'][:8]}")
    for rel, h in man["tracked"].items():
        p = os.path.join(restore_to, rel)
        if not os.path.isfile(p) or sha(p) != h:
            problems.append(f"tracked {rel}")
    for rel, h in man["local"].items():
        p = os.path.join(proj, rel)
        if not os.path.isfile(p) or sha(p) != h:
            problems.append(f"local {rel}")
    rc = subprocess.run([sys.executable, os.path.join(proj, "system", "restore_check.py"), proj, "--source", proj],
                        capture_output=True, text=True)
    chk = subprocess.run([sys.executable, os.path.join(proj, "system", "check_state.py")], capture_output=True, text=True, cwd=proj)
    res = dict(backup=backup, restored=restore_to, head=head[:12], tracked=len(man["tracked"]), local=len(man["local"]),
               encrypted=man["encrypted"], problems=problems, restore_check_exit=rc.returncode,
               check_state=(chk.stdout.strip().splitlines() or [""])[-1], ok=not problems and rc.returncode == 0
               and chk.returncode == 0)
    print(json.dumps(res, indent=1))
    return res


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["create", "verify"])
    ap.add_argument("--dest"); ap.add_argument("--backup"); ap.add_argument("--restore-to")
    ap.add_argument("--age-recipient"); ap.add_argument("--age-identity")
    a = ap.parse_args()
    r = create(a.dest, a.age_recipient) if a.cmd == "create" else verify(a.backup, a.restore_to, a.age_identity)
    sys.exit(0 if a.cmd == "create" or r["ok"] else 1)
