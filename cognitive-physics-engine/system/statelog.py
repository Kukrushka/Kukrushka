"""Project event log and current state: write order, crash recovery, checks (standard library only).

The event log (events.jsonl) is the source of truth. SYSTEM_STATE.json is a cache of it:
  state content     = state_after of the latest event that carries one
  based_on_event    = id of the last event
  events_head       = hash of the last line
so the state can always be rebuilt from the log, and a state that disagrees with the log is an error.

Write order for every append (under an exclusive lock):
  1. verify(): refuse to write unless the log and the state are consistent;
  2. write the event line + newline in one write, flush, fsync;     <- the event is now committed
  3. write the new state to SYSTEM_STATE.json.tmp, fsync, rename over SYSTEM_STATE.json, fsync the dir.
A crash before 2 completes leaves either nothing or a line without its final newline (PARTIAL_LAST_LINE).
A crash between 2 and 3 leaves the state one step behind the log (STATE_BEHIND_LOG): rebuilt by recover().
The rename in 3 is atomic on POSIX file systems, so the state file is never half written.

Status words (verify() returns one):
  OK                 log and state agree
  OK_LEGACY          no event carries state_after yet; head and based_on_event agree (older log format)
  STATE_BEHIND_LOG   the last event(s) are committed but the state was not updated: recover() fixes it
  PARTIAL_LAST_LINE  the last line is incomplete: nothing is changed automatically; a human runs
                     quarantine_partial(), which moves the fragment to a side file
  CHAIN_BROKEN       an earlier line was edited or removed: stop, restore from backup
  STATE_AHEAD        the state cites an event or hash the log does not have (log cut or replaced): stop
  STATE_MISMATCH     the state content differs from what the log says: stop (hand edit?)
  BAD_EVENT          a line violates the schema: stop
"""
import fcntl, hashlib, json, os, time
from contextlib import contextmanager

CLAIM_STATUS = {"VERIFIED", "REFUTED", "HYPOTHESIS", "UNKNOWN", "BLOCKED", "FAILED", "INFO"}
# what the claim status rests on, weakest to strongest
EVIDENCE = ["RECORDED", "CODE_CHECKED", "INDEPENDENTLY_RECHECKED", "CONFIRMED_ON_GX10"]
WHERE = {"cloud_container", "gx10", "human", "unknown"}
STATE_STATUS = CLAIM_STATUS | {"NOT_SELECTED", "NOT_DONE", "DONE", "PASSED", "NEEDS_IVAN_DECISION"}
REQUIRED_V2 = ["id", "t", "schema", "kind", "actor", "summary", "claim_status", "evidence_level", "where", "prev_hash"]
REQUIRED_LEGACY = ["id", "t", "kind", "actor", "summary", "status", "prev_hash"]
RECOVERABLE = {"STATE_BEHIND_LOG"}
GOOD = {"OK", "OK_LEGACY"}


def line_hash(line):
    return hashlib.sha256(line.rstrip("\n").encode()).hexdigest()[:16]


class Store:
    def __init__(self, directory):
        self.dir = directory
        self.events = os.path.join(directory, "events.jsonl")
        self.state = os.path.join(directory, "SYSTEM_STATE.json")
        self.lockfile = os.path.join(directory, ".lock")

    @contextmanager
    def lock(self):
        with open(self.lockfile, "a") as f:
            fcntl.flock(f, fcntl.LOCK_EX)
            try:
                yield
            finally:
                fcntl.flock(f, fcntl.LOCK_UN)

    # ------------------------------------------------------------ reading
    def read_raw(self):
        return open(self.events, "rb").read().decode("utf-8") if os.path.exists(self.events) else ""

    def read_state(self):
        return json.load(open(self.state, encoding="utf-8")) if os.path.exists(self.state) else None

    def parse(self):
        """Returns (events, lines, last_hash, problem) without changing anything."""
        raw = self.read_raw()
        if raw and not raw.endswith("\n"):
            return None, None, None, ("PARTIAL_LAST_LINE", "last line has no final newline: the write did not complete")
        lines = [l for l in raw.split("\n") if l.strip()]
        events, prev = [], "GENESIS"
        for n, line in enumerate(lines, 1):
            try:
                e = json.loads(line)
            except json.JSONDecodeError:
                kind = "PARTIAL_LAST_LINE" if n == len(lines) else "BAD_EVENT"
                return None, None, None, (kind, f"line {n} is not JSON")
            if e.get("prev_hash") != prev:
                return None, None, None, ("CHAIN_BROKEN", f"{e.get('id')}: prev_hash does not match line {n - 1}")
            bad = schema_problem(e, n, events)
            if bad:
                return None, None, None, ("BAD_EVENT", bad)
            events.append(e)
            prev = line_hash(line)
        return events, lines, prev, None

    def expected_state(self, events, last_hash):
        content = next((e["state_after"] for e in reversed(events) if "state_after" in e), None)
        if content is None:
            return None
        return dict(content, based_on_event=events[-1]["id"], events_head=last_hash)

    def verify(self):
        """(status, detail). Read-only: running it any number of times changes nothing."""
        events, _, last, problem = self.parse()
        if problem:
            return problem
        st = self.read_state()
        if st is None:
            return ("STATE_BEHIND_LOG", "no state file") if events else ("OK", "empty")
        bad = state_status_problem(st)
        if bad:
            return "STATE_MISMATCH", bad
        ids = [e["id"] for e in events]
        if st.get("based_on_event") not in ids:
            return "STATE_AHEAD", f"state cites {st.get('based_on_event')}, which the log does not contain"
        pos = ids.index(st["based_on_event"])
        prefix_hash = "GENESIS"
        for line in self._lines(events)[: pos + 1]:
            prefix_hash = line_hash(line)
        if st.get("events_head") != prefix_hash:
            return "STATE_AHEAD", "events_head does not match the cited event: the log was changed"
        exp = self.expected_state(events, last)
        if exp is None:
            if pos == len(events) - 1:
                return "OK_LEGACY", "no event carries state_after yet"
            return "STATE_BEHIND_LOG", "legacy log; state behind but cannot be rebuilt (no state_after)"
        if pos < len(events) - 1:
            return "STATE_BEHIND_LOG", f"state at {st['based_on_event']}, log at {ids[-1]}"
        if st != exp:
            diff = sorted(k for k in set(st) | set(exp) if st.get(k) != exp.get(k))
            return "STATE_MISMATCH", f"state differs from the log in: {diff}"
        return "OK", f"{len(events)} events, state version {st.get('version')}"

    def _lines(self, events):
        return [l for l in self.read_raw().split("\n") if l.strip()][: len(events)]

    # ------------------------------------------------------------ writing
    def _write_state(self, st, _crash_before_rename=False):
        tmp = self.state + ".tmp"
        with open(tmp, "w", encoding="utf-8") as f:
            json.dump(st, f, ensure_ascii=False, indent=1)
            f.write("\n")
            f.flush(); os.fsync(f.fileno())
        if _crash_before_rename:                         # test hook: crash after the tmp file, before rename
            raise SystemExit("simulated crash before rename")
        os.replace(tmp, self.state)
        d = os.open(self.dir, os.O_RDONLY)
        try:
            os.fsync(d)
        finally:
            os.close(d)

    def append(self, event, state_after=None, _crash_after_event=False, _crash_before_rename=False):
        """Append one event; state_after (full new state content, without based_on_event/events_head)
        is required when the state changes. Returns the event id."""
        with self.lock():
            status, detail = self.verify()
            if status not in GOOD:
                raise RuntimeError(f"refusing to append: {status}: {detail}")
            events, _, last, _ = self.parse()
            e = dict(id=f"e-{len(events) + 1:06d}", t=time.strftime("%Y-%m-%dT%H:%M:%S"), schema=2, **event)
            if state_after is not None:
                e["state_after"] = {k: v for k, v in state_after.items() if k not in ("based_on_event", "events_head")}
            e["prev_hash"] = last
            bad = schema_problem(e, len(events) + 1, events)
            if bad:
                raise ValueError(bad)
            if self.expected_state(events, last) is None and state_after is None:
                raise ValueError("the first schema-2 event must carry state_after, so the state can be rebuilt")
            line = json.dumps(e, ensure_ascii=False)
            with open(self.events, "a", encoding="utf-8") as f:
                f.write(line + "\n")
                f.flush(); os.fsync(f.fileno())
            if _crash_after_event:                       # test hook: simulate a crash in the window
                raise SystemExit("simulated crash after the event was committed")
            events.append(e)
            self._write_state(self.expected_state(events, line_hash(line)), _crash_before_rename)
            return e["id"]

    def recover(self):
        """Rebuild SYSTEM_STATE.json from the log when, and only when, the state is behind it."""
        with self.lock():
            status, detail = self.verify()
            if status in GOOD:
                return status, "nothing to do"
            if status not in RECOVERABLE:
                return status, f"not recoverable automatically: {detail}"
            events, _, last, _ = self.parse()
            exp = self.expected_state(events, last)
            if exp is None:
                return "STATE_BEHIND_LOG", "cannot rebuild: no event carries state_after"
            self._write_state(exp)
            if os.path.exists(self.state + ".tmp"):
                os.remove(self.state + ".tmp")
            return self.verify()

    def quarantine_partial(self):
        """Human-invoked only. Moves an incomplete last line (never committed: no final newline, or not
        JSON) to events.partial-<time>.txt and cuts the log back to the last complete line."""
        with self.lock():
            status, _ = self.verify()
            if status != "PARTIAL_LAST_LINE":
                return status, "no partial line"
            raw = self.read_raw()
            cut = raw.rstrip("\n").rfind("\n") + 1 if raw.endswith("\n") else raw.rfind("\n") + 1
            frag = raw[cut:]
            side = os.path.join(self.dir, f"events.partial-{time.strftime('%Y%m%dT%H%M%S')}.txt")
            with open(side, "x", encoding="utf-8") as f:
                f.write(frag); f.flush(); os.fsync(f.fileno())
            os.chmod(side, 0o600)
            with open(self.events, "r+b") as f:
                f.truncate(len(raw[:cut].encode("utf-8"))); f.flush(); os.fsync(f.fileno())
        status = self.verify()[0]
        if status in GOOD:                               # record the repair itself, so it is not silent
            self.append(dict(kind="repair", actor="human", where="unknown", claim_status="INFO",
                             evidence_level="RECORDED",
                             summary="incomplete last line moved aside by quarantine_partial",
                             refs=dict(fragment_file=os.path.basename(side),
                                       fragment_sha256=hashlib.sha256(frag.encode()).hexdigest(),
                                       fragment_bytes=len(frag.encode()))))
        return status, f"fragment saved to {os.path.basename(side)}"


def schema_problem(e, n, earlier):
    if e.get("id") != f"e-{n:06d}":
        return f"line {n}: id {e.get('id')} should be e-{n:06d}"
    legacy = e.get("schema") != 2
    for k in (REQUIRED_LEGACY if legacy else REQUIRED_V2):
        if k not in e:
            return f"{e['id']}: missing {k}"
    if legacy:
        if e["status"] not in CLAIM_STATUS:
            return f"{e['id']}: status {e['status']} not allowed"
    else:
        if e["claim_status"] not in CLAIM_STATUS:
            return f"{e['id']}: claim_status {e['claim_status']} not allowed"
        if e["evidence_level"] not in EVIDENCE + ["NONE"]:
            return f"{e['id']}: evidence_level {e['evidence_level']} not allowed"
        if e["where"] not in WHERE:
            return f"{e['id']}: where {e['where']} not allowed"
        if e["claim_status"] in ("VERIFIED", "REFUTED") and e["evidence_level"] in ("RECORDED", "NONE"):
            return f"{e['id']}: {e['claim_status']} needs evidence_level CODE_CHECKED or stronger"
        if e["evidence_level"] == "CONFIRMED_ON_GX10" and e["where"] != "gx10":
            return f"{e['id']}: CONFIRMED_ON_GX10 only for events recorded on the GX10"
    ids = {x["id"] for x in earlier}
    for rel in ("refines", "supersedes", "annotates"):
        if rel in e:
            if not isinstance(e[rel], dict) or not e[rel].get("reason"):
                return f"{e['id']}: {rel} needs ids and a reason"
            for ref in e[rel].get("ids", []):
                if ref not in ids:
                    return f"{e['id']}: {rel} {ref} is not an earlier event"
    return None


def state_status_problem(st):
    def walk(x, path):
        if isinstance(x, dict):
            for k, v in x.items():
                if k == "status" and isinstance(v, str) and v not in STATE_STATUS:
                    return f"{path}.status = {v} not allowed"
                r = walk(v, f"{path}.{k}")
                if r:
                    return r
        elif isinstance(x, list):
            for i, v in enumerate(x):
                r = walk(v, f"{path}[{i}]")
                if r:
                    return r
    return walk(st, "state")


def effective_evidence(events):
    """Evidence level per event id. Legacy events have none of their own; an `annotates` event may
    set it (legacy_evidence_level). Default for a legacy event: RECORDED."""
    out = {}
    for e in events:
        if e.get("schema") == 2:
            out[e["id"]] = e["evidence_level"]
            for ref in e.get("annotates", {}).get("ids", []):
                lvl = e["annotates"].get("legacy_evidence_level")
                if lvl:
                    out[ref] = lvl
        else:
            out.setdefault(e["id"], "RECORDED")
    return out
