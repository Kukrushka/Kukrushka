"""Level-2 tests: engine logic with a fake model. They say nothing about real models or real benefit."""
import json, os, random, sys, tempfile, tomllib
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "engine"))
import core

RULES = tomllib.load(open(os.path.join(HERE, "..", "config.example.toml"), "rb"))["rules"]


class FakeLLM:
    model = "fake"
    def __init__(self, help_tool=True, garble=False):
        self.help_tool, self.garble = help_tool, garble
    def chat(self, system, user, max_tokens=800):
        if "Combine these steps" in user:
            return json.dumps(dict(name="TEST TOOL", question="q?", procedure="1. a", output_schema="x",
                                   not_applicable_when="y", test="t", instruction="look for a working poc",
                                   closest_known_method="none"))
        if self.garble:
            return "no verdict here"
        t = user.lower()
        real = "sanitizer" in t or (self.help_tool and "analysis tool" in system and "poc" in t)
        return "reasoning\nVERDICT: " + ("REAL" if real else "INVALID")


class FakeBench:
    critical_label = "real"
    groups = [("r0", "r1")]
    def items(self):
        return ([dict(id=f"r{i}", label="real", year="2026", text="poc sanitizer" if i < 6 else "poc") for i in range(40)]
                + [dict(id=f"s{i}", label="slop", year="2025", text="nonsense") for i in range(30)])
    def data_hash(self): return "d"
    def prompt_hash(self): return "p"
    def predict(self, llm, item, instruction):
        system = "triage" + ("\n\nApply this analysis tool before deciding:\n" + instruction if instruction else "")
        ans = llm.chat(system, item["text"])
        return ("real" if "VERDICT: REAL" in ans else "slop") if "VERDICT" in ans else "unparsed", ans


def test_mcnemar():
    assert core.mcnemar_exact(0, 0) == 1.0
    assert core.mcnemar_exact(15, 0) < 0.001
    assert abs(core.mcnemar_exact(3, 3) - 1.0) < 1e-9


def test_candidate_counts():
    c = core.candidates(core.load_catalog(), 3)
    assert sum(len(x) == 2 for x in c) == 28 and sum(len(x) == 3 for x in c) == 150


def test_split_is_stratified_deterministic_and_keeps_groups():
    b = FakeBench()
    d1, h1 = core.split(b.items(), 0.3, 7, b.groups)
    d2, h2 = core.split(b.items(), 0.3, 7, b.groups)
    assert [x["id"] for x in h1] == [x["id"] for x in h2]
    assert not {x["id"] for x in d1} & {x["id"] for x in h1}
    assert sum(x["label"] == "slop" for x in h1) == 9
    ids = {x["id"] for x in h1}
    assert ("r0" in ids) == ("r1" in ids)


def test_real_improvement_passes_dev():
    rows = core.evaluate(FakeLLM(), FakeBench(), FakeBench().items(), "look for a working poc")
    res = core.summarize(rows, "real")
    assert res["tool_only_right"] == 34 and res["base_only_right"] == 0
    assert core.decide(res, RULES, "dev")["passed"]


def test_no_effect_does_not_pass():
    rows = core.evaluate(FakeLLM(help_tool=False), FakeBench(), FakeBench().items(), "anything")
    assert not core.decide(core.summarize(rows, "real"), RULES, "dev")["passed"]


def test_unparsed_answers_block_a_pass():
    rows = core.evaluate(FakeLLM(garble=True), FakeBench(), FakeBench().items(), "x")
    res = core.summarize(rows, "real")
    assert res["unparsed"] == 140 and not core.decide(res, RULES, "dev")["parse_ok"]


def test_holdout_alpha_is_bonferroni():
    assert abs(core.decide(dict(tool_only_right=1, base_only_right=0, p_value=1, miss_rate_increase_upper95=0,
                                unparsed=0, n=1), RULES, "holdout")["alpha"] - 0.05 / RULES["holdout_budget"]) < 1e-12


def test_round_logs_and_does_not_repeat():
    import run
    cat = core.load_catalog()
    with tempfile.TemporaryDirectory() as d:
        ledger = core.Ledger(os.path.join(d, "l.jsonl"))
        cfg = {"bench": {}, "max_chain": 2, "rules": RULES}
        rng = random.Random(1)
        assert run.one_round(cfg, cat, FakeLLM(), FakeLLM(), FakeBench(), ledger, rng)
        assert [e["kind"] for e in ledger.entries()] == ["proposal", "dev_result"]
        e = ledger.entries("dev_result")[0]
        assert e["provenance"]["rules"] and e["rows"][0]["tool_raw"]
        assert len(run.tried_chains(ledger, cat)) == 1


if __name__ == "__main__":
    for name, fn in list(globals().items()):
        if name.startswith("test_"):
            fn(); print("ok", name)
