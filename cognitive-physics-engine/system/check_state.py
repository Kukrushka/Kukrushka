"""Check the system state files without changing anything (standard library only).

- events.jsonl: every line parses, ids are consecutive, each event's prev_hash equals the hash of the
  previous line (an edited or deleted old line breaks the chain), and every refines/supersedes id exists
  and is older than the event that cites it.
- SYSTEM_STATE.json: required fields are present, based_on_event exists in the log, events_head equals
  the hash of the last event (so cutting lines off the end is caught too), and every
  status value is one of the allowed words.
- FREEZE drift: which frozen code files now differ from their FREEZE.json hash (reported, not an error:
  the freeze policy allows DEV-only code changes, and every run records its code version).

Usage: python3 system/check_state.py            (exit code 1 if anything is broken)
       python3 system/check_state.py --next-hash (prints prev_hash for the next event to append)
"""
import hashlib, json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
EVENTS = os.path.join(HERE, "events.jsonl")
STATE = os.path.join(HERE, "SYSTEM_STATE.json")
CLAIM_STATUS = {"VERIFIED", "REFUTED", "HYPOTHESIS", "UNKNOWN", "BLOCKED", "FAILED"}
REQUIRED_STATE = ["schema", "version", "updated", "updated_by", "based_on_event", "active", "repo", "catalog",
                  "freeze", "model", "executors", "host", "evidence_levels", "permissions", "limits",
                  "last_completed_step", "next_step"]
REQUIRED_EVENT = ["id", "t", "kind", "actor", "summary", "status", "prev_hash"]


def line_hash(line):
    return hashlib.sha256(line.rstrip("\n").encode()).hexdigest()[:16]


def check_events(errors):
    lines = [l for l in open(EVENTS, encoding="utf-8") if l.strip()]
    seen, prev = {}, "GENESIS"
    for n, line in enumerate(lines, 1):
        try:
            e = json.loads(line)
        except json.JSONDecodeError as x:
            errors.append(f"events line {n}: not JSON ({x})"); continue
        for k in REQUIRED_EVENT:
            if k not in e:
                errors.append(f"{e.get('id', n)}: missing {k}")
        if e.get("id") != f"e-{n:06d}":
            errors.append(f"line {n}: id {e.get('id')} should be e-{n:06d}")
        if e.get("prev_hash") != prev:
            errors.append(f"{e.get('id')}: prev_hash {e.get('prev_hash')} != {prev} (an earlier line was changed)")
        if e.get("status") not in CLAIM_STATUS | {"INFO"}:
            errors.append(f"{e.get('id')}: status {e.get('status')} not allowed")
        for rel in ("refines", "supersedes"):
            for ref in e.get(rel, {}).get("ids", []) if isinstance(e.get(rel), dict) else []:
                if ref not in seen:
                    errors.append(f"{e.get('id')}: {rel} {ref} is not an earlier event")
            if isinstance(e.get(rel), dict) and not e[rel].get("reason"):
                errors.append(f"{e.get('id')}: {rel} without a reason")
        seen[e.get("id")] = e
        prev = line_hash(line)
    return seen, prev


def check_state(errors, events):
    s = json.load(open(STATE, encoding="utf-8"))
    for k in REQUIRED_STATE:
        if k not in s:
            errors.append(f"state: missing {k}")
    if s.get("based_on_event") not in events:
        errors.append(f"state: based_on_event {s.get('based_on_event')} not in events.jsonl")

    def walk(x, path):
        if isinstance(x, dict):
            for k, v in x.items():
                if k == "status" and isinstance(v, str) and v not in CLAIM_STATUS | {"NOT_SELECTED", "NOT_DONE", "DONE", "PASSED"}:
                    errors.append(f"state: {path}.status = {v} not allowed")
                walk(v, f"{path}.{k}")
        elif isinstance(x, list):
            for i, v in enumerate(x):
                walk(v, f"{path}[{i}]")
    walk(s, "state")
    return s


def freeze_drift():
    fz = json.load(open(os.path.join(ROOT, "FREEZE.json")))
    out = {}
    for p, h in fz["code_files"].items():
        cur = hashlib.sha256(open(os.path.join(ROOT, p), "rb").read()).hexdigest()[:16]
        if cur != h:
            out[p] = dict(frozen=h, now=cur)
    return out


def main():
    errors = []
    events, last = check_events(errors)
    if "--next-hash" in sys.argv:
        print(last); return
    state = check_state(errors, events)
    if state.get("events_head") != last:
        errors.append(f"state: events_head {state.get('events_head')} != hash of the last event {last} "
                      "(log was cut, or events were added without updating the state)")
    drift = freeze_drift()
    recorded = set(state.get("freeze", {}).get("code_drift_since_freeze", []))
    if set(drift) != recorded:
        errors.append(f"state: code_drift_since_freeze {sorted(recorded)} but actual drift is {sorted(drift)}")
    print(f"events: {len(events)}, chain ok: {not any('prev_hash' in e for e in errors)}")
    print(f"state version {state.get('version')}, based on {state.get('based_on_event')}")
    print("freeze drift (allowed on DEV, recorded per run):", json.dumps(drift))
    for e in errors:
        print("ERROR", e)
    print("OK" if not errors else f"{len(errors)} problem(s)")
    sys.exit(1 if errors else 0)


if __name__ == "__main__":
    main()
