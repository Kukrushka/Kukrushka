"""Check the project log and state (read-only unless a repair flag is given). Standard library only.

  python3 system/check_state.py                       check; exit 1 unless OK / OK_LEGACY
  python3 system/check_state.py --recover             rebuild the state from the log, only if it is behind
  python3 system/check_state.py --quarantine-partial  human only: move an incomplete last line aside

Also reports which frozen code files differ from FREEZE.json and whether that matches what the state
records (state.freeze.code_drift_since_freeze). Status words: see statelog.py.
"""
import hashlib, json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import statelog


def freeze_drift(root=ROOT):
    fz = json.load(open(os.path.join(root, "FREEZE.json")))
    out = {}
    for p, h in fz["code_files"].items():
        cur = hashlib.sha256(open(os.path.join(root, p), "rb").read()).hexdigest()[:16]
        if cur != h:
            out[p] = dict(frozen=h, now=cur)
    return out


def main(directory=HERE, root=ROOT):
    store = statelog.Store(directory)
    if "--recover" in sys.argv:
        print("recover:", *store.recover())
    if "--quarantine-partial" in sys.argv:
        print("quarantine:", *store.quarantine_partial())
    status, detail = store.verify()
    print(f"log/state: {status} ({detail})")
    ok = status in statelog.GOOD
    if ok:
        st = store.read_state()
        drift = freeze_drift(root)
        recorded = set(st.get("freeze", {}).get("code_drift_since_freeze", []))
        print("freeze drift (allowed on DEV only; every run records its code version):", json.dumps(drift))
        if set(drift) != recorded:
            print(f"ERROR state records drift {sorted(recorded)} but actual drift is {sorted(drift)}")
            ok = False
        events, _, _, _ = store.parse()
        ev = statelog.effective_evidence(events)
        weak = [e["id"] for e in events if (e.get("claim_status") or e.get("status")) == "VERIFIED"
                and ev[e["id"]] == "RECORDED"]
        if weak:
            print("note: VERIFIED with evidence RECORDED only (written down, not re-checked):", ", ".join(weak))
    else:
        hint = {"STATE_BEHIND_LOG": "run with --recover",
                "PARTIAL_LAST_LINE": "a human runs --quarantine-partial, then appends an event about it",
                }.get(status, "stop; restore from backup or ask a human")
        print("action:", hint)
    print("OK" if ok else "NOT OK")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
