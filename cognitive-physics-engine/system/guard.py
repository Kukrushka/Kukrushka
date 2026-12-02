"""Run an engine command only after its snapshot checks out, and log the request and the outcome.

  python3 system/guard.py --manifest system/snapshots/curl-triage/v001/manifest.json -- smoke
  python3 system/guard.py --manifest ... -- pilot --tool PARADOX
  python3 system/guard.py --manifest ... -- confirm --name PARADOX --yes      (only with human permission)

Before the engine starts (and so before any model request):
  1. the project log and state are consistent (statelog.verify);
  2. the current code, data, split, prompts, rules, config and model settings equal the manifest;
  3. for confirm, the extra conditions in confirm_preconditions() hold. They close a gap in run.py:
     run.py identifies code by `git short HEAD` plus a bare "+dirty" flag, so two different uncommitted
     edits look identical to it. The guard refuses dirty experiment code for confirm and requires the
     passing DEV result to come from the same clean commit as the confirm snapshot.
The guard does not change run.py and cannot stop someone calling run.py directly; on the GX10 the
engine user should be given only this entry point (SYSTEM_PLAN.md, section 5).
"""
import json, os, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import snapshot, statelog

# Commands this guard version runs at all. confirm, loop, once and purge-raw are deliberately absent.
ALLOWED = {"smoke", "pilot", "report", "candidates", "select-baseline"}
NEEDS_APPROVAL = {"select-baseline"}           # one-time ADDENDUM write
FROZEN_KEYS = ("code", "model", "model_version", "generation", "data", "prompt", "rules", "mask_time")


def confirm_preconditions(manifest, ledger_entries, name):
    """List of reasons to refuse (empty = may proceed). Pure function: tested without a model."""
    why = []
    if manifest.get("stage") != "confirm":
        why.append("manifest stage is not confirm")
    miss = [k for k in snapshot.CRITICAL if snapshot.flatten(manifest).get(k) in (snapshot.U, False, None)]
    if miss:
        why.append(f"unknown or unclean: {miss}")
    sys.path.insert(0, HERE); import model_inventory
    inv_miss = model_inventory.complete(manifest.get("model", {}).get("inventory", {}))
    if inv_miss:
        why.append(f"model inventory incomplete: {inv_miss}")
    if manifest.get("git", {}).get("dirty_files"):
        why.append("experiment code has uncommitted changes")
    if not manifest.get("split", {}).get("holdout_equal_to_freeze"):
        why.append("holdout differs from FREEZE.json")
    if manifest.get("rules_hash") != manifest.get("freeze", {}).get("rules_hash"):
        why.append("rules differ from FREEZE.json")
    if "strongest_baseline" not in manifest.get("addendum", {}).get("content", {}):
        why.append("ADDENDUM has no strongest_baseline (choose it on DEV first)")
    code = manifest.get("engine_code_version", "")
    if "+dirty" in code or code in ("", "unknown"):
        why.append(f"engine code version {code!r} is not a clean commit")
    holdout = [e for e in ledger_entries if e.get("kind") == "holdout_result"]
    if holdout and min(e["t"] for e in holdout) < manifest.get("created", ""):
        why.append("the holdout was used before this snapshot was made: it is no longer independent")
    dev = [e for e in ledger_entries if e.get("kind") == "dev_result" and e.get("name") == name
           and e.get("decision", {}).get("passed") and e["provenance"].get("code") == code
           and e["provenance"].get("model") == manifest["model"]["name"]
           and e["provenance"].get("model_version") == manifest["model"]["config_version"]
           and e["provenance"].get("rules") == manifest.get("rules_hash")
           and e["provenance"].get("data") == manifest["data"]["data_hash"]]
    if not dev:
        why.append(f"no passing DEV result for {name} from the same clean commit, model, data and rules")
    return why


def main():
    if "--" not in sys.argv or "--manifest" not in sys.argv:
        sys.exit(__doc__)
    mpath = sys.argv[sys.argv.index("--manifest") + 1]
    cmd = sys.argv[sys.argv.index("--") + 1:]
    if not cmd or cmd[0] not in ALLOWED:
        sys.exit(f"{cmd[0] if cmd else '(none)'} is blocked in this guard version. Only {sorted(ALLOWED)} may run. "
                 "confirm, loop and once stay blocked until the bypass of this guard is closed on the GX10 "
                 "(SYSTEM_PLAN.md section 5); enabling them is a code change to ALLOWED with its own commit, "
                 "snapshot and human review, never an environment variable")
    cfg_path = os.path.join(ROOT, "config.toml")
    if "--config" in cmd:
        cfg_path = cmd[cmd.index("--config") + 1]
    store = statelog.Store(HERE)
    status, detail = store.verify()
    if status not in statelog.GOOD:
        sys.exit(f"log/state not consistent: {status}: {detail}")
    real = os.path.realpath(mpath)
    if not real.startswith(os.path.join(HERE, "snapshots") + os.sep):
        sys.exit("the manifest must be one written by snapshot.py under system/snapshots/")
    events, _, _, _ = store.parse()
    if not any(e.get("kind") == "snapshot_created" and e.get("refs", {}).get("sha256") == snapshot.fsha(real)
               for e in events):
        sys.exit("this manifest is not recorded in the project log (snapshot_created): refusing")
    m = json.load(open(real))
    cur = snapshot.rebuild(m, cfg_path)          # re-hashes every model file
    diff = snapshot.compare(m, cur)
    why = snapshot.refusal(cur)
    if why:
        sys.exit("setup not runnable: " + "; ".join(why))
    if diff:
        sys.exit(f"setup differs from {mpath}: {diff}; make a new snapshot (a new version) instead")
    if cmd[0] in NEEDS_APPROVAL and os.environ.get("CPE_HUMAN_APPROVED") != cmd[0]:
        sys.exit(f"{cmd[0]} needs explicit human permission: set CPE_HUMAN_APPROVED={cmd[0]} for this one run")
    if cmd and cmd[0] == "confirm":
        if m["stage"] != "confirm":
            sys.exit("confirm needs a confirm-stage snapshot")
        sys.path.insert(0, os.path.join(ROOT, "engine")); import core, tomllib
        _, cfg = snapshot.load_cfg(cfg_path)
        led = core.Ledger(os.path.join(ROOT, cfg.get("ledger", "data/ledger.jsonl"))).entries()
        name = cmd[cmd.index("--name") + 1] if "--name" in cmd else ""
        why = confirm_preconditions(m, led, name)
        if why:
            sys.exit("confirm refused: " + "; ".join(why))
    ref = dict(manifest=os.path.relpath(mpath, ROOT), manifest_sha256=snapshot.fsha(mpath), command=cmd)
    store.append(dict(kind="run_requested", actor="engine", where="unknown", summary=" ".join(cmd),
                      claim_status="INFO", evidence_level="RECORDED", refs=ref))
    rc = subprocess.call([sys.executable, os.path.join(ROOT, "engine", "run.py"), *cmd])
    store.append(dict(kind="run_finished", actor="engine", where="unknown", summary=f"{' '.join(cmd)} exit {rc}",
                      claim_status="INFO" if rc == 0 else "FAILED", evidence_level="RECORDED",
                      refs=dict(ref, exit_code=rc)))
    sys.exit(rc)


if __name__ == "__main__":
    main()
