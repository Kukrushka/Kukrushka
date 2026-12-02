"""Offline tests with a fake model: the whole loop runs without any server."""
import json, os, random, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "engine"))
import core


class FakeLLM:
    """Says REAL when the text mentions 'sanitizer'; with a tool instruction it also says REAL for 'poc'."""
    def chat(self, system, user, max_tokens=800):
        if "Combine these steps" in user:
            return json.dumps(dict(name="TEST TOOL", question="q?", procedure="1. a", test="t",
                                   instruction="look for a working poc", closest_known_method="none"))
        text = user.lower()
        real = "sanitizer" in text or ("analysis tool" in system and "poc" in text)
        return "reasoning...\nVERDICT: " + ("REAL" if real else "INVALID")


class FakeBench:
    critical_label = "real"
    def items(self):
        return ([dict(id=f"r{i}", label="real", text="poc sanitizer" if i < 5 else "poc") for i in range(20)] +
                [dict(id=f"s{i}", label="slop", text="nonsense") for i in range(20)])
    def predict(self, llm, item, instruction):
        system = "triage" + ("\n\nApply this analysis tool before deciding:\n" + instruction if instruction else "")
        ans = llm.chat(system, item["text"])
        return "real" if "VERDICT: REAL" in ans else "slop"


def test_mcnemar():
    assert core.mcnemar_exact(0, 0) == 1.0
    assert core.mcnemar_exact(15, 0) < 0.001
    assert abs(core.mcnemar_exact(3, 3) - 1.0) < 1e-9


def test_candidates_type_check():
    cat, _ = core.load_catalog()
    cands = core.candidates(cat, 2)
    assert cands and all(len(c) == 2 for c in cands)
    used = {tuple(t["components"]) for t in cat["tools"].values() if t["kind"] == "composite"}
    assert not any(tuple(c) in used for c in cands)


def test_verify_detects_a_real_improvement():
    res = core.verify(FakeLLM(), FakeBench(), "look for a working poc")
    assert res["tool_only_right"] == 15 and res["base_only_right"] == 0
    assert core.is_finding(res)


def test_round_writes_ledger():
    import run
    cat, _ = core.load_catalog()
    with tempfile.TemporaryDirectory() as d:
        ledger = core.Ledger(os.path.join(d, "l.jsonl"))
        cfg = {"bench": {}, "max_chain": 2}
        assert run.one_round(cfg, cat, FakeLLM(), FakeLLM(), FakeBench(), ledger, random.Random(1))
        kinds = [e["kind"] for e in ledger.entries()]
        assert kinds == ["proposal", "result"]
        assert ledger.entries("result")[0]["finding"] is True


if __name__ == "__main__":
    for name, fn in list(globals().items()):
        if name.startswith("test_"):
            fn(); print("ok", name)
