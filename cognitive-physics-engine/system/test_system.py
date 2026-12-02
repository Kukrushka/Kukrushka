"""Tests for the project log/state, snapshots and the confirm guard. Standard library only; no model,
no network, nothing outside temporary folders is written.   python3 system/test_system.py

Each test states what it shows and what it does not show (see SYSTEM_PLAN.md, section 10)."""
import hashlib, json, os, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import statelog, snapshot, guard

BASE_STATE = dict(schema="system_state/2", version=1, active=dict(stage="test"), model=dict(status="NOT_SELECTED"))
EV = dict(kind="test", actor="test", where="cloud_container", summary="x", claim_status="INFO", evidence_level="RECORDED")


def fresh():
    d = tempfile.mkdtemp()
    s = statelog.Store(d)
    s.append(dict(EV, kind="state_change"), state_after=BASE_STATE)
    return s


def fhash(p):
    return hashlib.sha256(open(p, "rb").read()).hexdigest()


def test_normal_append_and_idempotent_check():
    s = fresh(); s.append(EV); s.append(EV, state_after=dict(BASE_STATE, version=2))
    h = fhash(s.state), fhash(s.events)
    for _ in range(3):
        assert s.verify()[0] == "OK"
    assert (fhash(s.state), fhash(s.events)) == h          # checking changes nothing
    assert s.read_state()["version"] == 2 and s.read_state()["based_on_event"] == "e-000003"


def test_crash_between_event_and_state_is_recovered():
    s = fresh()
    try:
        s.append(EV, state_after=dict(BASE_STATE, version=2), _crash_after_event=True)
    except SystemExit:
        pass
    assert s.verify()[0] == "STATE_BEHIND_LOG"
    assert s.verify()[0] == "STATE_BEHIND_LOG"              # a second check does not "fix" or worsen it
    try:
        s.append(EV); assert False, "append must refuse while the state is behind"
    except RuntimeError:
        pass
    assert s.recover()[0] == "OK"
    assert s.read_state()["version"] == 2                   # the committed event wins
    assert s.recover() == ("OK", "nothing to do")           # recover is idempotent


def test_crash_before_state_rename_leaves_old_state_and_is_recovered():
    s = fresh()
    try:
        s.append(EV, state_after=dict(BASE_STATE, version=2), _crash_before_rename=True)
    except SystemExit:
        pass
    assert os.path.exists(s.state + ".tmp") and s.read_state()["version"] == 1   # old state intact, never half written
    assert s.verify()[0] == "STATE_BEHIND_LOG"
    assert s.recover()[0] == "OK" and not os.path.exists(s.state + ".tmp") and s.read_state()["version"] == 2


def test_two_crashes_in_a_row_then_one_recover():
    s = fresh()
    for v in (2, 3):
        try:
            s.append(EV, state_after=dict(BASE_STATE, version=v), _crash_after_event=True)
        except (SystemExit, RuntimeError):
            pass
    assert s.verify()[0] == "STATE_BEHIND_LOG"     # second append was refused, log has only one extra event
    assert s.recover()[0] == "OK" and s.read_state()["version"] == 2


def test_stale_tmp_state_is_ignored():
    s = fresh()
    open(s.state + ".tmp", "w").write("{half")
    assert s.verify()[0] == "OK"


def test_partial_last_line_is_detected_and_only_quarantined_on_request():
    s = fresh(); s.append(EV)
    with open(s.events, "a") as f:
        f.write('{"id": "e-000003", "kind": "te')              # crash in the middle of a write
    before = fhash(s.events)
    assert s.verify()[0] == "PARTIAL_LAST_LINE"
    assert s.verify()[0] == "PARTIAL_LAST_LINE" and fhash(s.events) == before
    assert s.recover()[0] == "PARTIAL_LAST_LINE"             # recover() never touches the log
    try:
        s.append(EV); assert False
    except RuntimeError:
        pass
    st, msg = s.quarantine_partial()
    assert st == "OK", (st, msg)
    side = [f for f in os.listdir(s.dir) if f.startswith("events.partial-")]
    assert len(side) == 1 and open(os.path.join(s.dir, side[0])).read().startswith('{"id": "e-000003"')
    assert oct(os.stat(os.path.join(s.dir, side[0])).st_mode)[-3:] == "600"
    events, _, _, _ = s.parse()
    rep = events[-1]
    assert rep["kind"] == "repair" and rep["refs"]["fragment_sha256"] == hashlib.sha256(
        open(os.path.join(s.dir, side[0]), "rb").read()).hexdigest()            # repair is logged with the fragment hash
    assert s.quarantine_partial()[1] == "no partial line"                     # second call: nothing to do
    s.append(EV); assert s.verify()[0] == "OK"


def test_complete_but_invalid_last_line_is_partial_not_silently_kept():
    s = fresh()
    with open(s.events, "a") as f:
        f.write("{not json}\n")
    assert s.verify()[0] == "PARTIAL_LAST_LINE"


def test_edited_old_line_breaks_chain_and_is_not_recovered():
    s = fresh(); s.append(EV); s.append(EV)
    lines = open(s.events).read().splitlines()
    lines[1] = lines[1].replace('"summary": "x"', '"summary": "y"')
    open(s.events, "w").write("\n".join(lines) + "\n")
    assert s.verify()[0] == "CHAIN_BROKEN"
    assert s.recover()[0] == "CHAIN_BROKEN"


def test_cut_log_is_state_ahead():
    s = fresh(); s.append(EV)
    lines = open(s.events).read().splitlines()
    open(s.events, "w").write("\n".join(lines[:-1]) + "\n")
    assert s.verify()[0] == "STATE_AHEAD"


def test_hand_edited_state_is_mismatch():
    s = fresh()
    st = s.read_state(); st["model"]["status"] = "VERIFIED"
    json.dump(st, open(s.state, "w"))
    assert s.verify()[0] == "STATE_MISMATCH"


def test_verified_needs_more_than_recorded():
    s = fresh()
    for bad in (dict(EV, claim_status="VERIFIED"),
                dict(EV, claim_status="VERIFIED", evidence_level="CONFIRMED_ON_GX10")):   # where=cloud
        try:
            s.append(bad); assert False, bad
        except ValueError:
            pass
    s.append(dict(EV, claim_status="VERIFIED", evidence_level="CODE_CHECKED"))
    assert s.verify()[0] == "OK"


def test_supersedes_needs_earlier_id_and_reason():
    s = fresh()
    for bad in (dict(EV, supersedes=dict(ids=["e-000009"], reason="r")), dict(EV, supersedes=dict(ids=["e-000001"]))):
        try:
            s.append(bad); assert False
        except ValueError:
            pass


def test_real_project_log_is_consistent():
    """Shows: the committed system/ files pass the same checks. Does not show: their content is true."""
    assert statelog.Store(HERE).verify()[0] == "OK"


def test_snapshot_detects_changes_and_lists_unknowns():
    m = snapshot.build("smoke", os.path.join(ROOT, "config.example.toml"))
    m["created"] = "2026-12-02T00:00:00"
    again = snapshot.build("smoke", os.path.join(ROOT, "config.example.toml"))
    assert snapshot.compare(m, again) == []
    assert "model.inventory.weights_sha256" in snapshot.unknowns(m) and "model.name" in snapshot.unknowns(m)
    assert m["split"]["holdout_equal_to_freeze"] is True and m["split"]["holdout_n"] == 46
    changed = json.loads(json.dumps(m)); changed["code_files"]["engine/core.py"] = "0" * 64
    assert "code_files.engine/core.py" in snapshot.compare(changed, again)
    changed = json.loads(json.dumps(m)); changed["rules"]["min_effect"] = 0.01
    assert "rules.min_effect" in snapshot.compare(changed, again)


def _confirm_manifest(**kw):
    m = dict(stage="confirm", created="2026-12-10T00:00:00", engine_code_version="abc1234",
             git=dict(clean_experiment_code=True, dirty_files=[]),
             split=dict(holdout_equal_to_freeze=True), rules_hash="R", freeze=dict(rules_hash="R"),
             addendum=dict(content=dict(strongest_baseline=dict(value="year_rule"))), data=dict(data_hash="D"),
             model=dict(name="m", config_version="v",
                        inventory=dict(source="S", revision="sha256:r", format="gguf", quantization="Q4_K_M",
                                       weights_sha256="w", license_sha256="l", all_files_verified=True)))
    m.update(kw); return m


DEV_OK = dict(kind="dev_result", t="2026-12-09T00:00:00", name="PARADOX", decision=dict(passed=True),
              provenance=dict(code="abc1234", model="m", model_version="v", rules="R", data="D"))


def test_confirm_guard_accepts_only_the_fully_matching_setup():
    assert guard.confirm_preconditions(_confirm_manifest(), [DEV_OK], "PARADOX") == []
    assert guard.confirm_preconditions(_confirm_manifest(), [], "PARADOX")                       # no DEV pass
    assert guard.confirm_preconditions(_confirm_manifest(engine_code_version="abc1234+dirty"),
                                       [dict(DEV_OK, provenance=dict(DEV_OK["provenance"], code="abc1234+dirty"))],
                                       "PARADOX")                                                  # dirty refused
    assert guard.confirm_preconditions(_confirm_manifest(), [dict(DEV_OK, provenance=dict(DEV_OK["provenance"], code="def5678"))],
                                       "PARADOX")                                                  # other commit
    m = _confirm_manifest(); m["model"]["inventory"]["weights_sha256"] = "UNKNOWN"
    assert guard.confirm_preconditions(m, [DEV_OK], "PARADOX")                                    # unknown digest
    assert guard.confirm_preconditions(_confirm_manifest(addendum=dict(content={})), [DEV_OK], "PARADOX")
    early = dict(kind="holdout_result", t="2026-12-05T00:00:00")
    assert guard.confirm_preconditions(_confirm_manifest(), [DEV_OK, early], "PARADOX")           # holdout used before


def test_guard_blocks_confirm_loop_once_before_any_other_step():
    """Shows: guard.py refuses these commands first, without reading a manifest or touching the log.
    Does not show: that run.py cannot be started some other way (that is the OS layer, test_os_boundaries)."""
    for c in ("confirm", "loop", "once", "purge-raw"):
        r = subprocess.run([sys.executable, os.path.join(HERE, "guard.py"), "--manifest", "/nonexistent", "--", c],
                           capture_output=True, text=True)
        assert r.returncode != 0 and "blocked in this guard version" in r.stderr, (c, r.stderr)


def test_guard_rejects_a_manifest_not_made_by_snapshot_py():
    tmp = tempfile.mkdtemp(); fake = os.path.join(tmp, "manifest.json"); open(fake, "w").write("{}")
    r = subprocess.run([sys.executable, os.path.join(HERE, "guard.py"), "--manifest", fake, "--", "smoke"],
                       capture_output=True, text=True)
    assert r.returncode != 0 and "under system/snapshots" in r.stderr, r.stderr


def test_engine_code_version_cannot_tell_two_dirty_edits_apart():
    """Documents the gap the guard closes (reads run.py's code_version; does not change engine code).
    Shows: two different uncommitted edits give the same version string. Does not show anything about
    confirm on real data."""
    d = tempfile.mkdtemp()
    subprocess.run(["git", "clone", "-q", os.path.dirname(ROOT), d], check=True)
    proj = os.path.join(d, os.path.basename(ROOT))
    probe = ("import sys; sys.path.insert(0, 'engine'); import core; print(core.code_version())")
    versions = []
    for extra in ("# edit A\n", "# edit B, different\n"):
        subprocess.run(["git", "-C", d, "checkout", "-q", "--", "."], check=True)
        open(os.path.join(proj, "engine", "core.py"), "a").write(extra)
        versions.append(subprocess.run([sys.executable, "-c", probe], cwd=proj, capture_output=True, text=True).stdout.strip())
    shutil.rmtree(d)
    assert versions[0] == versions[1] and versions[0].endswith("+dirty"), versions


if __name__ == "__main__":
    n = 0
    for k, f in list(globals().items()):
        if k.startswith("test_"):
            f(); n += 1; print("ok", k)
    print(f"{n} system tests passed (cloud container; no model, no GX10)")
