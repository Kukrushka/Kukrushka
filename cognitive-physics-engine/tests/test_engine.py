"""L2a unit tests and L2b simulated runs with a fake model. They say nothing about real models or benefit."""
import json, os, random, sys, tempfile, tomllib
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "engine"))
sys.path.insert(0, os.path.join(HERE, "..", "catalog"))
import core, contracts

CFG = tomllib.load(open(os.path.join(HERE, "..", "config.example.toml"), "rb"))
RULES = CFG["rules"]


# ------------------------------------------------------------------ L2a: statistics and bookkeeping
def test_mcnemar():
    assert core.mcnemar_exact(0, 0) == 1.0 and core.mcnemar_exact(15, 0) < 0.001
    assert abs(core.mcnemar_exact(3, 3) - 1.0) < 1e-9


def test_cp_upper_zero_events_is_not_zero():
    # the old bootstrap bound returned 0 here; that was the error the review pointed out
    assert abs(core.cp_upper(0, 31) - 0.1122) < 0.002
    assert core.cp_upper(31, 31) == 1.0


def test_wilson_and_newcombe_bounds():
    lo, hi = core.wilson(40, 46)
    assert 0.73 < lo < 0.76 and 0.93 < hi < 0.96
    lo, hi = core.newcombe_paired(30, 8, 0, 8)
    assert lo > 0 and hi < 0.35


def test_noninferiority_cannot_be_claimed_with_31_real():
    rows = [dict(truth="real", tool="real", checklist="real") for _ in range(31)] + \
           [dict(truth="slop", tool="slop", checklist="real") for _ in range(15)]
    cmp = core.compare(rows, "tool", "checklist", "real")
    rec = core.compare_recall(rows, "tool", "checklist", "real")
    summ = core.summarize([dict(r, none="real", year="2025") for r in rows], "real", ("none", "checklist", "tool"))
    d = core.decide(cmp, rec, summ, RULES, "holdout", fixed_strongest="checklist")
    assert d["recall_status"].startswith("UNKNOWN")
    assert abs(d["alpha_per_test"] - 0.01) < 1e-12          # family 0.05 / 5 attempts
    assert d["significant"] and d["min_effect_met"] and d["passed"]   # 15 vs 0 discordant: p ~ 6e-5


def test_recall_table_is_paired():
    rows = ([dict(truth="real", tool="real", checklist="real")] * 20 + [dict(truth="real", tool="real", checklist="slop")] * 3
            + [dict(truth="real", tool="slop", checklist="real")] * 5 + [dict(truth="real", tool="slop", checklist="slop")] * 3)
    r = core.compare_recall(rows, "tool", "checklist", "real")
    assert r["table"] == {"both_found": 20, "only_tool": 3, "only_checklist": 5, "both_missed": 3}
    lo, hi = r["recall_diff_ci95_two_sided"]
    assert lo < r["recall_diff"] < hi and r["recall_diff"] == -2 / 31


def test_eight_fixes_minimum_matches_alpha():
    assert core.mcnemar_exact(8, 0) < 0.01 <= core.mcnemar_exact(7, 0)


def test_min_effect_is_separate_from_significance():
    rows = [dict(truth="real", tool="real", checklist="slop")] * 9 + [dict(truth="real", tool="real", checklist="real")] * 300
    cmp = core.compare(rows, "tool", "checklist", "real")
    rec = core.compare_recall(rows, "tool", "checklist", "real")
    summ = core.summarize([dict(r, none="real") for r in rows], "real", ("none", "checklist", "tool"))
    d = core.decide(cmp, rec, summ, RULES, "holdout", fixed_strongest="checklist")
    assert d["significant"] and not d["min_effect_met"] and not d["passed"]   # p small, gain only 2.9 points


def test_remote_endpoint_is_refused():
    import run
    try:
        run.check_local({"model": {"base_url": "https://api.example.com/v1"}})
        assert False
    except SystemExit:
        pass
    run.check_local({"model": {"base_url": "http://127.0.0.1:11434/v1"}})


def test_interrupted_run_resumes_without_losing_answers():
    import run
    cat = core.load_catalog()
    with tempfile.TemporaryDirectory() as d:
        run.RAW_DIR = os.path.join(d, "raw")
        ledger = core.Ledger(os.path.join(d, "l.jsonl"))
        class Flaky(FakeLLM):
            calls = 0
            def chat(self, system, user, max_tokens=None):
                Flaky.calls += 1
                if Flaky.calls == 50:
                    raise ConnectionError("boom")
                return super().chat(system, user, max_tokens)
        try:
            run.run_conditions(CFG, cat, Flaky(), FakeBench(), ledger, items_fake(), "PARADOX", ["PARADOX"],
                               contracts.instruction("PARADOX"), "dev", 0)
            assert False
        except RuntimeError:
            pass
        assert not ledger.entries("dev_result") and not ledger.entries("run_complete")
        raw_files = os.listdir(run.RAW_DIR)
        lines = [json.loads(l) for l in open(os.path.join(run.RAW_DIR, raw_files[0]))]
        assert len(raw_files) == 1 and sum(l["status"] == "ok" for l in lines) == 49
        assert sum(l["status"] == "started" for l in lines) == 50 and sum(l["status"] == "error" for l in lines) == 1
        before = Flaky.calls
        rec = run.run_conditions(CFG, cat, Flaky(), FakeBench(), ledger, items_fake(), "PARADOX", ["PARADOX"],
                                 contracts.instruction("PARADOX"), "dev", 0)
        assert Flaky.calls - before == 70 * 3 - 49            # only the missing calls are made
        assert len(ledger.entries("run_start")) == 1 and len(ledger.entries("run_complete")) == 1
        assert rec["decision"]["passed"] and rec["retried_after_lost_answer"] == []


def test_crash_after_answer_before_save_is_retried_and_marked():
    """At-least-once: the answer of call 30 is received but the process dies before it is written."""
    import run
    cat = core.load_catalog()
    with tempfile.TemporaryDirectory() as d:
        run.RAW_DIR = os.path.join(d, "raw")
        ledger = core.Ledger(os.path.join(d, "l.jsonl"))
        real_journal = run.journal_for
        def dying_journal(rid):
            w = real_journal(rid); n = {"ok": 0}
            def write(e):
                if e["status"] == "ok":
                    n["ok"] += 1
                    if n["ok"] == 30:
                        raise SystemExit("killed between answer and save")
                w(e)
            return write
        run.journal_for = dying_journal
        try:
            run.run_conditions(CFG, cat, FakeLLM(), FakeBench(), ledger, items_fake(), "PARADOX", ["PARADOX"],
                               contracts.instruction("PARADOX"), "dev", 0)
            assert False
        except SystemExit:
            pass
        finally:
            run.journal_for = real_journal
        rec = run.run_conditions(CFG, cat, FakeLLM(), FakeBench(), ledger, items_fake(), "PARADOX", ["PARADOX"],
                                 contracts.instruction("PARADOX"), "dev", 0)
        assert len(rec["retried_after_lost_answer"]) == 1          # visible in the result
        lines = [json.loads(l) for f in os.listdir(run.RAW_DIR) for l in open(os.path.join(run.RAW_DIR, f))]
        assert sum(bool(l.get("retry_after_lost_answer")) for l in lines) == 1


def test_typed_groups_are_separate():
    items = items_fake() + [dict(id="dupA", label="slop", year="2025", reporter="p1", text="same words " * 30),
                            dict(id="dupB", label="slop", year="2025", reporter="p2", text="same words " * 30),
                            dict(id="isA", label="real", year="2026", reporter="p3", text="x", cve_ids=["CVE-1"]),
                            dict(id="isB", label="slop", year="2026", reporter="p4", text="y", cve_ids=["CVE-1"])]
    tg, _ = core.typed_groups(items)
    assert tg["duplicate_group"]["dupA"] == tg["duplicate_group"]["dupB"] and "r0" not in tg["duplicate_group"]
    assert tg["issue_group"]["isA"] == tg["issue_group"]["isB"]
    assert tg["author_group"]["r0"] == tg["author_group"]["r9"] and "dupA" not in tg["author_group"]


def test_strongest_baseline_includes_year_rule():
    rows = ([dict(truth="real", tool="real", checklist="slop", none="slop", year_rule="real")] * 20
            + [dict(truth="slop", tool="slop", checklist="slop", none="slop", year_rule="slop")] * 20)
    summ = core.summarize(rows, "real", ("none", "checklist", "tool", "year_rule"))
    d = core.decide(core.compare(rows, "tool", "checklist", "real"), core.compare_recall(rows, "tool", "checklist", "real"),
                    summ, RULES, "dev")
    assert d["significant"] and d["strongest_baseline"] == "year_rule" and not d["passed"]   # beats checklist, not year


def test_junction_is_a_data_reference_check():
    good = {"claim": "c1 overflow", "refuting_observation": "len check", "kind": "code", "ref_claim": "c1 overflow",
            "report_rules_it_out": "no", "ref_refuting_observation": "len check"}
    assert contracts.check_output("PARADOX", good, "")["reference_integrity"]
    bad = dict(good, ref_claim="something else")
    assert contracts.check_output("PARADOX", bad, "")["reference_integrity"] is False


def test_frozen_holdout_cannot_change():
    import run, bench_curl
    from bench_curl import CurlTriage
    real = CurlTriage(os.path.join(HERE, "..", "..", "verify-layer", "data"))
    dev, hold = run._splits(CFG, real)
    with tempfile.TemporaryDirectory() as d:
        old = run.FREEZE
        run.FREEZE = os.path.join(d, "FREEZE.json")
        try:
            json.dump(dict(holdout_ids=sorted(i["id"] for i in hold)), open(run.FREEZE, "w"))
            assert len(run.splits(CFG, real)[1]) == 46                       # unchanged -> fine
            json.dump(dict(holdout_ids=sorted(i["id"] for i in hold)[1:]), open(run.FREEZE, "w"))
            try:
                run.splits(CFG, real); assert False
            except SystemExit:
                pass
        finally:
            run.FREEZE = old


def test_negative_categories_cover_all_slop():
    from bench_curl import CurlTriage
    items = CurlTriage(os.path.join(HERE, "..", "..", "verify-layer", "data")).items()
    import collections
    c = collections.Counter(i["category"] for i in items)
    assert c["positive_new_confirmed_defect"] == 103 and sum(v for k, v in c.items() if k != "positive_new_confirmed_defect") == 49


def test_holdout_decision_needs_baseline_fixed_on_dev():
    rows = [dict(truth="real", tool="real", checklist="slop", none="slop", year_rule="slop")] * 10
    summ = core.summarize(rows, "real", ("none", "checklist", "tool", "year_rule"))
    cmp, rec = core.compare(rows, "tool", "checklist", "real"), core.compare_recall(rows, "tool", "checklist", "real")
    try:
        core.decide(cmp, rec, summ, RULES, "holdout"); assert False
    except ValueError:
        pass
    assert core.decide(cmp, rec, summ, RULES, "holdout", fixed_strongest="year_rule")["strongest_baseline"] == "year_rule"


def test_report_and_baseline_selection_use_dev_only():
    import run, io, contextlib
    cat = core.load_catalog()
    with tempfile.TemporaryDirectory() as d:
        run.RAW_DIR = os.path.join(d, "raw")
        old = run.ADDENDUM; run.ADDENDUM = os.path.join(d, "ADDENDUM.json")
        try:
            ledger = core.Ledger(os.path.join(d, "l.jsonl"))
            rec = run.run_conditions(CFG, cat, FakeLLM(), FakeBench(), ledger, items_fake(), "PARADOX", ["PARADOX"],
                                     contracts.instruction("PARADOX"), "dev", 0)
            buf = io.StringIO()
            with contextlib.redirect_stdout(buf):
                run.cmd_report(ledger, rec["run_id"])
            out = buf.getvalue()
            assert "| tool vs checklist (primary) |" in out and "model calls 210" in out and "UNKNOWN" in out
            try:
                run.cmd_select_baseline(ledger); assert False      # primary variant must be fixed first
            except SystemExit:
                pass
            run.write_addendum_field("primary_mask_time", False, "test")
            with contextlib.redirect_stdout(io.StringIO()):
                run.cmd_select_baseline(ledger)
            assert run.addendum()["strongest_baseline"]["value"] == "year_rule"
            try:
                run.write_addendum_field("strongest_baseline", "none", "x"); assert False   # write-once
            except SystemExit:
                pass
        finally:
            run.ADDENDUM = old


def test_candidate_counts_reconcile():
    import itertools
    cat = core.load_catalog()
    bases = core.search_bases(cat)
    st = [core.classify_chain(cat, c) for c in itertools.permutations(bases, 2)]
    assert len(st) == 552 and sum(s == "new" for s, _ in st) == 28
    assert sum(r == "reversal of an existing composite" for _, r in st) == 4
    c = core.candidates(cat, 3)
    assert sum(len(x) == 2 for x in c) == 28 and sum(len(x) == 3 for x in c) == 150


def items_fake():
    out = []
    for i in range(40):
        out.append(dict(id=f"r{i}", label="real", year="2026" if i < 30 else "2025", reporter="big" if i < 10 else f"u{i}",
                        text="poc sanitizer" if i < 6 else "poc"))
    for i in range(30):
        out.append(dict(id=f"s{i}", label="slop", year="2025" if i < 25 else "2026", reporter=f"v{i}", text=f"nonsense {i}"))
    return out


def test_split_groups_reporters_and_is_deterministic():
    items = items_fake()
    groups, _ = core.find_groups(items)
    d1, h1 = core.split(items, 0.3, 7, groups, 3)
    d2, h2 = core.split(items, 0.3, 7, groups, 3)
    assert [x["id"] for x in h1] == [x["id"] for x in h2]
    assert not {x["id"] for x in d1} & {x["id"] for x in h1}
    assert not any(x["reporter"] == "big" for x in h1)      # big group stays in DEV


def test_year_matched_has_no_year_signal():
    ym = core.year_matched(items_fake(), 1)
    for y in {x["year"] for x in ym}:
        labs = [x["label"] for x in ym if x["year"] == y]
        assert labs.count("real") == labs.count("slop")


def test_contract_instructions_are_deterministic():
    assert contracts.instruction("PARADOX") == contracts.instruction("PARADOX")
    assert "refuting_observation" in contracts.required_fields("PARADOX")


# ------------------------------------------------------------------ L2b: simulated runs
class FakeLLM:
    model = "fake"; base_url = "http://fake"; gen = {}
    def __init__(self, help_tool=True, garble=False):
        self.help_tool, self.garble = help_tool, garble
    def chat(self, system, user, max_tokens=None):
        if "Combine these steps" in user:
            return json.dumps(dict(name="TEST TOOL", question="q?", steps=[dict(does="a", uses_from_previous="-",
                                   output_fields="x")], not_applicable_when="y", test="t", closest_known_method="none"))
        if self.garble:
            return "no verdict"
        t = user.lower()
        is_tool = "Tool " in system and "CHECKLIST" not in system
        real = "sanitizer" in t or (self.help_tool and is_tool and "poc" in t)
        block = ("<steps>" + json.dumps({"claim": "cookie parser overflows", "refuting_observation": "the cookie parser checks length",
                                          "kind": "code", "ref_claim": "cookie parser overflows", "report_rules_it_out": "no",
                                          "ref_refuting_observation": "the cookie parser checks length"}) + "</steps>") if is_tool else ""
        return block + "\nVERDICT: " + ("REAL" if real else "INVALID")


class FakeBench:
    critical_label = "real"; mask_time = False; is_fake = True
    def items(self): return items_fake()
    def data_hash(self): return "d"
    def prompt_hash(self): return "p"
    def predict(self, llm, item, instruction):
        import bench_curl
        system = "triage" + ("\n\nApply this analysis before deciding:\n" + instruction if instruction else "")
        ans = llm.chat(system, "Report:\n\n" + item["text"])
        lab = ("real" if "VERDICT: REAL" in ans else "slop") if "VERDICT" in ans else "unparsed"
        return lab, ans, bench_curl.check_contract(ans, instruction)


def run_fake(llm):
    import run
    with tempfile.TemporaryDirectory() as d:
        run.RAW_DIR = os.path.join(d, "raw")
        ledger = core.Ledger(os.path.join(d, "l.jsonl"))
        items = items_fake()
        rec = run.run_conditions(CFG, core.load_catalog(), llm, FakeBench(), ledger, items, "PARADOX", ["PARADOX"],
                                 contracts.instruction("PARADOX"), "dev", 0)
        assert oct(os.stat(ledger.path).st_mode & 0o777) == "0o600"
        return rec


def test_real_effect_passes_dev_and_contract_is_checked():
    rec = run_fake(FakeLLM())
    assert rec["primary"]["only_cond_right"] == 34 and rec["decision"]["passed"]
    assert rec["format"]["schema_ok"] == 1.0


def test_no_effect_does_not_pass():
    assert not run_fake(FakeLLM(help_tool=False))["decision"]["passed"]


def test_unparsed_blocks_a_pass():
    rec = run_fake(FakeLLM(garble=True))
    assert not rec["decision"]["parse_ok"] and not rec["decision"]["passed"]


def test_discovery_round_logs_and_does_not_repeat():
    import run
    cat = core.load_catalog()
    with tempfile.TemporaryDirectory() as d:
        run.RAW_DIR = os.path.join(d, "raw")
        ledger = core.Ledger(os.path.join(d, "l.jsonl"))
        cfg = dict(CFG, max_chain=2, bench=dict(CFG["bench"], n_items=20))
        orig = run.splits
        run.splits = lambda c, b: (items_fake(), [])
        try:
            assert run.one_round(cfg, cat, FakeLLM(), FakeLLM(), FakeBench(), ledger, random.Random(1))
        finally:
            run.splits = orig
        assert [e["kind"] for e in ledger.entries()] == ["proposal", "run_start", "dev_result", "run_complete"]
        dec = ledger.entries("dev_result")[0]["decision"]
        assert dec["screen_only"] and not dec["passed"]      # no contract -> cannot be a candidate
        assert len(run.tried_chains(ledger, cat)) == 1


if __name__ == "__main__":
    n = 0
    for name, fn in list(globals().items()):
        if name.startswith("test_"):
            fn(); n += 1; print("ok", name)
    print(f"{n} tests passed (L2a+L2b only)")
