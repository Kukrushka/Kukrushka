"""Freeze the protocol before any model run: hashes of code, data, catalog, prompts, rules and the exact
HOLDOUT list. After this, the holdout can never change (run.py refuses), and confirm requires these rules.
Code, prompts and thresholds may still change, but only on DEV; every result records what it ran with.

Run once: python3 audit/freeze.py --yes   (refuses to overwrite an existing FREEZE.json)
"""
import glob, hashlib, json, os, subprocess, sys, time, tomllib
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "engine")); sys.path.insert(0, os.path.join(ROOT, "catalog"))
import core, run, contracts, bench_curl
from bench_curl import CurlTriage


def fhash(p):
    return hashlib.sha256(open(p, "rb").read()).hexdigest()[:16]


def main():
    if os.path.exists(run.FREEZE):
        sys.exit("FREEZE.json exists; the freeze is final")
    if "--yes" not in sys.argv:
        sys.exit("this freezes the holdout permanently; rerun with --yes")
    cfg = tomllib.load(open(os.path.join(ROOT, "config.example.toml"), "rb"))
    bench = CurlTriage(os.path.join(ROOT, "..", "verify-layer", "data"))
    dev, hold = run._splits(cfg, bench)
    prompts = {"system": bench_curl.SYSTEM, "CHECKLIST": contracts.instruction("CHECKLIST"),
               **{n: contracts.instruction(n) for n in contracts.CONTRACTS}}
    ids = sorted(i["id"] for i in hold)
    fz = dict(created=time.strftime("%Y-%m-%dT%H:%M:%S"),
              git_parent=subprocess.run(["git", "-C", ROOT, "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip(),
              code_files={os.path.relpath(p, ROOT): fhash(p) for p in sorted(glob.glob(os.path.join(ROOT, "engine", "*.py"))
                                                                              + glob.glob(os.path.join(ROOT, "catalog", "*.py")))},
              data_hash=bench.data_hash(), catalog_hash=core.sha(core.load_catalog()["tools"]),
              prompt_hashes={k: core.sha(v) for k, v in prompts.items()}, rules_hash=core.sha(cfg["rules"]),
              rules=cfg["rules"], dev_size=len(dev), holdout_size=len(hold), holdout_ids=ids,
              holdout_hash=core.sha(ids),
              policy=("holdout is fixed; all tuning of code, prompts, thresholds and tools happens on DEV only; "
                      "the holdout is scored by `confirm` under these rules, at most holdout_budget times, "
                      "each tool once; after that a new external test set is required"))
    json.dump(fz, open(run.FREEZE, "w"), indent=1)
    print(json.dumps({k: v for k, v in fz.items() if k not in ("holdout_ids", "code_files", "rules")}, indent=1))


if __name__ == "__main__":
    main()
