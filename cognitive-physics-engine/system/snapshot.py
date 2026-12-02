"""Experiment snapshots: written and checked BEFORE the first model request of a run (smoke included).

  python3 system/snapshot.py create --stage smoke|pilot|confirm --model-kind ollama|dir --model-store PATH
          [--config config.toml] [--executor NAME ...]
  python3 system/snapshot.py check  system/snapshots/curl-triage/v001/manifest.json [--config ...]

The model is described by system/model_inventory.py from the actual files (every weight blob re-hashed),
not by a typed-in hash. `create` refuses for every real stage when the inventory is incomplete (model not
installed, a blob missing or changed, source/quantization/license unknown) or when the inventory name
differs from config [model].name.

`create` writes system/snapshots/<experiment>/vNNN/manifest.json once (never overwritten; a change makes
vNNN+1) and records an event. `check` recomputes everything and lists every difference; it changes
nothing. Unknown values are written as "UNKNOWN", never guessed. Reads the experiment code, does not
change it. The model is not contacted.
"""
import argparse, glob, hashlib, json, os, platform, subprocess, sys, tomllib

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
EXPERIMENT = "curl-triage"
U = "UNKNOWN"
# fields that may not be UNKNOWN for a confirm snapshot
CRITICAL = ["model.name", "git.clean_experiment_code"]      # plus a complete model inventory


def fsha(p):
    return hashlib.sha256(open(p, "rb").read()).hexdigest()


def git(*a):
    try:
        return subprocess.run(["git", "-C", ROOT, *a], capture_output=True, text=True).stdout.strip()
    except OSError:
        return ""


def load_cfg(path):
    p = path if os.path.exists(path) else os.path.join(ROOT, "config.example.toml")
    return p, tomllib.load(open(p, "rb"))


def build(stage, cfg_path, model_kind=None, model_store=None, executors_used=()):
    sys.path.insert(0, HERE); import model_inventory
    sys.path.insert(0, os.path.join(ROOT, "engine")); sys.path.insert(0, os.path.join(ROOT, "catalog"))
    import core, run, contracts, bench_curl
    from bench_curl import CurlTriage
    cfg_file, cfg = load_cfg(cfg_path)
    d = os.path.expanduser(cfg["bench"]["curl_data_dir"])
    bench = CurlTriage(d if os.path.isabs(d) else os.path.join(ROOT, d), mask_time=cfg["bench"].get("mask_time", False))
    dev, hold = run._splits(cfg, bench)
    fz = run.frozen() or {}
    prompts = {"system": bench_curl.SYSTEM, "CHECKLIST": contracts.instruction("CHECKLIST"),
               **{n: contracts.instruction(n) for n in contracts.CONTRACTS}}
    code_paths = sorted(glob.glob(os.path.join(ROOT, "engine", "*.py")) + glob.glob(os.path.join(ROOT, "catalog", "*.py"))
                        + [os.path.join(ROOT, "catalog", "catalog.json")])
    dirty = git("status", "--porcelain", "--", "engine", "catalog")
    m = cfg.get("model", {})
    name = m.get("name", U)
    reg = json.load(open(os.path.join(ROOT, "architecture", "executors.json")))["executors"]
    hold_ids = sorted(i["id"] for i in hold)
    return dict(
        schema=1, experiment=EXPERIMENT, stage=stage,
        git=dict(commit=git("rev-parse", "HEAD") or U, short=git("rev-parse", "--short", "HEAD") or U,
                 clean_experiment_code=(not dirty) if dirty is not None else U,
                 dirty_files=sorted(l[3:] for l in dirty.splitlines()) if dirty else []),
        code_files={os.path.relpath(p, ROOT): fsha(p) for p in code_paths},
        engine_code_version=core.code_version(),
        freeze=dict(file_sha256=fsha(run.FREEZE) if fz else U, holdout_hash=fz.get("holdout_hash", U),
                    rules_hash=fz.get("rules_hash", U),
                    code_files_equal_to_freeze={p: (fz["code_files"][p] == fsha(os.path.join(ROOT, p))[:16])
                                                for p in fz.get("code_files", {})}),
        addendum=dict(file_sha256=fsha(run.ADDENDUM) if os.path.exists(run.ADDENDUM) else U, content=run.addendum()),
        data=dict(dir=cfg["bench"]["curl_data_dir"], data_hash=bench.data_hash(), n=len(bench.items())),
        split=dict(dev_n=len(dev), holdout_n=len(hold), dev_ids_hash=core.sha(sorted(i["id"] for i in dev)),
                   holdout_ids_hash=core.sha(hold_ids), holdout_equal_to_freeze=hold_ids == fz.get("holdout_ids")),
        catalog_hash=core.sha(core.load_catalog()["tools"]),
        prompts={k: core.sha(v) for k, v in prompts.items()}, bench_prompt_hash=bench.prompt_hash(),
        rules=cfg["rules"], rules_hash=core.sha(cfg["rules"]),
        config=dict(file=os.path.relpath(cfg_file, ROOT), file_sha256=fsha(cfg_file),
                    is_example=os.path.basename(cfg_file) == "config.example.toml",
                    generation=cfg.get("generation", {}), bench=cfg.get("bench", {}), limits=cfg.get("limits", {}),
                    seed=cfg.get("seed", 0)),
        model=dict(name=U if (not name or name.startswith("REPLACE")) else name,
                   config_version=m.get("version", U) or U, base_url=m.get("base_url", U),
                   store=dict(kind=model_kind or U, path=model_store or U),
                   inventory=model_inventory.inventory(model_kind, model_store, name)),
        executors=[dict(name=e["name"], version=e.get("version", U), sha256=e.get("sha256", U), status=e["status"])
                   for e in reg if e["name"] in executors_used],
        host=dict(machine=platform.machine() or U, system=platform.system() or U, python=platform.python_version()),
    )


VOLATILE = {"stage"}           # not compared


def flatten(x, p=""):
    if isinstance(x, dict):
        out = {}
        for k, v in x.items():
            out.update(flatten(v, f"{p}.{k}" if p else k))
        return out
    return {p: x}


def compare(manifest, current):
    a, b = flatten({k: v for k, v in manifest.items() if k not in VOLATILE and k != "created"}), \
        flatten({k: v for k, v in current.items() if k not in VOLATILE})
    return sorted(k for k in set(a) | set(b) if a.get(k) != b.get(k))


def unknowns(manifest):
    return sorted(k for k, v in flatten(manifest).items() if v == U)


def refusal(m):
    """Reasons a snapshot for a real run may not be made (empty = may be made)."""
    sys.path.insert(0, HERE); import model_inventory
    why = []
    inv = m["model"]["inventory"]
    miss = model_inventory.complete(inv)
    if miss:
        why.append(f"model inventory incomplete: {miss} {inv.get('problems', [])}")
    if m["model"]["name"] == U:
        why.append("config [model].name is not set")
    elif inv.get("kind") == "ollama" and inv.get("name") not in (m["model"]["name"], m["model"]["name"] + ":latest"):
        why.append(f"config names {m['model']['name']} but the inventory is of {inv.get('name')}")
    if m["stage"] == "confirm" and not m["git"]["clean_experiment_code"]:
        why.append("experiment code has uncommitted changes")
    if m["stage"] == "confirm" and m["executors"] and any(e["status"] != "VERIFIED" for e in m["executors"]):
        why.append("an executor is not VERIFIED")
    return why


def rebuild(m, cfg_path):
    return build(m["stage"], cfg_path, m["model"]["store"]["kind"] if m["model"]["store"]["kind"] != U else None,
                 m["model"]["store"]["path"] if m["model"]["store"]["path"] != U else None,
                 [e["name"] for e in m["executors"]])


def next_dir():
    base = os.path.join(HERE, "snapshots", EXPERIMENT)
    n = len(glob.glob(os.path.join(base, "v[0-9][0-9][0-9]"))) + 1
    return os.path.join(base, f"v{n:03d}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["create", "check"])
    ap.add_argument("manifest", nargs="?")
    ap.add_argument("--stage", choices=["smoke", "pilot", "confirm"])
    ap.add_argument("--config", default=os.path.join(ROOT, "config.toml"))
    ap.add_argument("--model-kind", choices=["ollama", "dir"]); ap.add_argument("--model-store")
    ap.add_argument("--executor", action="append", default=[])
    a = ap.parse_args()
    if a.cmd == "create":
        if not a.stage:
            sys.exit("--stage is required")
        m = build(a.stage, a.config, a.model_kind, a.model_store, a.executor)
        import time
        m["created"] = time.strftime("%Y-%m-%dT%H:%M:%S")
        why = refusal(m)
        if why:
            sys.exit("snapshot refused: " + "; ".join(why))
        d = next_dir(); os.makedirs(d)
        path = os.path.join(d, "manifest.json")
        with open(path, "x", encoding="utf-8") as f:            # write-once
            json.dump(m, f, ensure_ascii=False, indent=1); f.write("\n")
        sys.path.insert(0, HERE); import statelog
        statelog.Store(HERE).append(dict(kind="snapshot_created", actor="human_or_engine", where="unknown",
                                         summary=f"snapshot {os.path.relpath(path, ROOT)} for {a.stage}",
                                         claim_status="INFO", evidence_level="RECORDED",
                                         refs=dict(path=os.path.relpath(path, ROOT), sha256=fsha(path),
                                                   unknown_fields=unknowns(m))))
        print(path); print("UNKNOWN fields:", unknowns(m))
    else:
        m = json.load(open(a.manifest))
        cur = rebuild(m, a.config)
        diff = compare(m, cur)
        print("differences:", diff or "none"); print("UNKNOWN fields:", unknowns(m))
        sys.exit(1 if diff else 0)


if __name__ == "__main__":
    main()
