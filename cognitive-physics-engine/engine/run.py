"""Run the engine.

  python3 engine/run.py candidates            # list untried combinations that type-check
  python3 engine/run.py once  --config C.toml  # one discover+verify round
  python3 engine/run.py loop  --config C.toml  # run forever (GX10)
  python3 engine/run.py baseline --config C.toml --tool "FALSIFIER"   # test an existing tool

Results: data/ledger.jsonl (every proposal and result, failures included).
"""
import argparse, json, os, random, sys, time, tomllib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import core
from bench_curl import CurlTriage


def make(cfg):
    m = cfg["model"]
    llm = core.LLM(m["base_url"], m["name"], os.environ.get(m.get("api_key_env", ""), "none"))
    judge = cfg.get("judge_model")
    proposer = core.LLM(judge["base_url"], judge["name"], os.environ.get(judge.get("api_key_env", ""), "none"),
                        temperature=0.7) if judge else llm
    d = os.path.expanduser(cfg["bench"]["curl_data_dir"])
    bench = CurlTriage(d if os.path.isabs(d) else os.path.join(core.ROOT, d))
    ledger = core.Ledger(os.path.join(core.ROOT, cfg.get("ledger", "data/ledger.jsonl")))
    return llm, proposer, bench, ledger


def tool_instruction(cat, name):
    t = cat["tools"][name]
    return f"{name}: {t.get('question') or t.get('does')}. Test: {t.get('test', '')}".strip()


def one_round(cfg, cat, llm, proposer, bench, ledger, rng):
    tried = {tuple(e["chain"]) for e in ledger.entries("proposal") if e.get("catalog") == core.catalog_hash(cat)}
    pool = [c for c in core.candidates(cat, cfg.get("max_chain", 3)) if tuple(c) not in tried]
    if not pool:
        print("nothing left to try for this catalog version")
        return False
    chain = rng.choice(pool)
    spec = core.propose(proposer, cat, chain)
    if not spec:
        ledger.add("proposal", chain=chain, catalog=core.catalog_hash(cat), ok=False)
        return True
    ledger.add("proposal", chain=chain, catalog=core.catalog_hash(cat), ok=True, spec=spec)
    res = core.verify(llm, bench, spec["instruction"], cfg["bench"].get("n_items"), seed=rng.randint(0, 10**6))
    rows = res.pop("rows")
    finding = core.is_finding(res, cfg.get("alpha", 0.05))
    ledger.add("result", chain=chain, name=spec.get("name"), finding=finding, **res, rows=rows)
    print(f"{' -> '.join(chain)} [{spec.get('name')}]: base {res['base_acc']:.2f} tool {res['tool_acc']:.2f} "
          f"p={res['p_value']:.3f} missed real {res['base_missed_critical']}->{res['tool_missed_critical']}")
    if finding:
        core.notify(cfg, f"Finding: {spec.get('name')}",
                    f"{' -> '.join(chain)}\n{spec.get('question')}\naccuracy {res['base_acc']:.2f} -> "
                    f"{res['tool_acc']:.2f} on {res['n']} items, p={res['p_value']:.3f}\n"
                    f"closest known method: {spec.get('closest_known_method')}")
    return True


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["candidates", "once", "loop", "baseline"])
    ap.add_argument("--config", default=os.path.join(core.ROOT, "config.toml"))
    ap.add_argument("--tool")
    a = ap.parse_args()
    cat, _ = core.load_catalog()
    if a.cmd == "candidates":
        try:
            for c in core.candidates(cat):
                print(" -> ".join(c))
        except BrokenPipeError:
            pass
        return
    cfg = tomllib.load(open(a.config, "rb"))
    llm, proposer, bench, ledger = make(cfg)
    rng = random.Random(cfg.get("seed", 0))
    if a.cmd == "baseline":
        res = core.verify(llm, bench, tool_instruction(cat, a.tool), cfg["bench"].get("n_items"))
        rows = res.pop("rows")
        ledger.add("result", chain=[a.tool], name=a.tool, finding=core.is_finding(res), **res, rows=rows)
        print(json.dumps(res, indent=1))
    elif a.cmd == "once":
        one_round(cfg, cat, llm, proposer, bench, ledger, rng)
    else:
        while True:
            cat, _ = core.load_catalog()          # picks up catalog edits; new hash re-opens old chains
            if not one_round(cfg, cat, llm, proposer, bench, ledger, rng):
                time.sleep(cfg.get("idle_sleep_s", 3600))


if __name__ == "__main__":
    main()
