"""Which real files can the executor user read, and where can it write? Read-only audit, standard library.

Run AS the executor user (on the GX10: sudo -u cpe-exec python3 -I exec_access_audit.py --out audit.json).
It walks the given roots, never opens file contents (os.access only), skips /proc, /sys, /dev, /run, and
reports: readable files per root, writable directories, and readable paths that look sensitive (project,
data/, journals, model stores, keys, configs). Nothing is changed.

  python3 -I exec_access_audit.py [--roots / /srv /home /etc /media] [--max-files 300000] [--out f.json]
"""
import json, os, re, sys, time

SKIP = ("/proc", "/sys", "/dev", "/run")
SENSITIVE = re.compile(r"(cognitive-physics-engine|/data/|ledger\.jsonl|events\.jsonl|SYSTEM_STATE|FREEZE\.json|"
                       r"ADDENDUM|config\.toml|\.ollama|/models?/|\.ssh/|id_rsa|id_ed25519|\.env$|\.netrc|"
                       r"\.age$|cpe\.key|sudoers|shadow|\.git/)", re.I)


def audit(roots, max_files):
    out = dict(t=time.strftime("%Y-%m-%dT%H:%M:%S"), uid=os.getuid(), gid=os.getgid(), roots={}, writable_dirs=[],
               sensitive_readable=[], truncated=False)
    seen = 0
    for root in roots:
        readable = 0
        for d, dirs, files in os.walk(root, onerror=lambda e: None):
            if d.startswith(SKIP):
                dirs[:] = []; continue
            dirs[:] = [x for x in dirs if not os.path.join(d, x).startswith(SKIP)]
            if os.access(d, os.W_OK):
                out["writable_dirs"].append(d)
            for f in files:
                p = os.path.join(d, f)
                seen += 1
                if seen > max_files:
                    out["truncated"] = True; break
                if os.access(p, os.R_OK):
                    readable += 1
                    if SENSITIVE.search(p) and len(out["sensitive_readable"]) < 500:
                        out["sensitive_readable"].append(p)
            if out["truncated"]:
                break
        out["roots"][root] = dict(readable_files=readable)
    out["writable_dirs"] = sorted(set(out["writable_dirs"]))[:500]
    return out


if __name__ == "__main__":
    a = sys.argv
    roots = a[a.index("--roots") + 1:] if "--roots" in a else ["/", ]
    roots = [r for r in roots if not r.startswith("--")]
    if "--max-files" in a:
        roots = [r for r in roots if r != a[a.index("--max-files") + 1]]
    mx = int(a[a.index("--max-files") + 1]) if "--max-files" in a else 300000
    res = audit(roots, mx)
    if "--out" in a:
        json.dump(res, open(a[a.index("--out") + 1], "w"), indent=1)
    print(json.dumps(dict(uid=res["uid"], roots=res["roots"], writable_dirs=res["writable_dirs"][:30],
                          sensitive_readable=res["sensitive_readable"][:30], truncated=res["truncated"]), indent=1))
