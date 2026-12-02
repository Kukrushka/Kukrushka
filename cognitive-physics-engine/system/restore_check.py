"""Check a restored copy against the original, then run the checks inside the copy. Changes neither.

  python3 system/restore_check.py <restored_project_dir> [--source <project_dir>] [--out result.json]

<restored_project_dir> is the cognitive-physics-engine folder inside the restored copy. Compares sha256 of
every file that matters (frozen files, system log and state, snapshots, experiment code, curl data), runs
`system/check_state.py` and `tests/test_engine.py` in the copy, and writes a JSON result. data/ (ledger
and raw answers) is not in git: it is compared only if both sides have it, and reported otherwise.
"""
import glob, hashlib, json, os, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
PATTERNS = ["FREEZE.json", "ADDENDUM.json", "PROTOCOL.md", "config.example.toml", "system/*.json*",
            "system/*.py", "system/snapshots/**/*.json", "engine/*.py", "catalog/*.py", "catalog/*.json",
            "architecture/*.json", "tests/*.py", "../verify-layer/data/**/*.json", "data/*.jsonl", "data/raw/*.jsonl"]


def files(root):
    out = {}
    for pat in PATTERNS:
        for p in glob.glob(os.path.join(root, pat), recursive=True):
            if os.path.isfile(p):
                out[os.path.normpath(os.path.relpath(p, root))] = hashlib.sha256(open(p, "rb").read()).hexdigest()
    return out


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    dst = os.path.abspath(sys.argv[1])
    src = os.path.abspath(sys.argv[sys.argv.index("--source") + 1]) if "--source" in sys.argv else ROOT
    a, b = files(src), files(dst)
    missing = sorted(k for k in a if k not in b and not k.startswith("data"))
    differ = sorted(k for k in a if k in b and a[k] != b[k])
    data_note = ("data/ compared" if any(k.startswith("data") for k in a) and any(k.startswith("data") for k in b)
                 else "data/ (ledger, raw answers) absent on one side: NOT checked")
    runs = {}
    for name, cmd in (("check_state", [sys.executable, os.path.join(dst, "system", "check_state.py")]),
                      ("tests", [sys.executable, os.path.join(dst, "tests", "test_engine.py")])):
        r = subprocess.run(cmd, capture_output=True, text=True, cwd=dst)
        runs[name] = dict(exit_code=r.returncode, last_line=(r.stdout.strip().splitlines() or [""])[-1])
    ok = not missing and not differ and all(v["exit_code"] == 0 for v in runs.values())
    res = dict(t=time.strftime("%Y-%m-%dT%H:%M:%S"), source=src, restored=dst, files_compared=len(a),
               missing=missing, differ=differ, data=data_note, runs=runs, ok=ok,
               restored_file_sha256=b)
    out = sys.argv[sys.argv.index("--out") + 1] if "--out" in sys.argv else None
    if out:
        json.dump(res, open(out, "w"), indent=1)
    print(json.dumps({k: v for k, v in res.items() if k != "restored_file_sha256"}, indent=1))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
