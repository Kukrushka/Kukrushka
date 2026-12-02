"""Run the engine. See PROTOCOL.md for the rules; they are read from config.toml [rules].

  python3 engine/run.py candidates                     # list chains that type-check (L1 only)
  python3 engine/run.py pilot --tool FALSIFIER         # existing tool on DEV, no notification
  python3 engine/run.py once                           # one discover + DEV evaluation round
  python3 engine/run.py loop                           # repeat within limits; touch data/STOP to stop
  python3 engine/run.py confirm --name "X" --yes       # spend one HOLDOUT confirmation on a DEV candidate

Every call to the model and its raw output is written to data/ledger.jsonl with code, model, prompt,
data and catalog versions. The holdout is never touched except by `confirm`.
"""
import argparse, datetime, json, os, random, sys, time, tomllib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import core
from bench_curl import CurlTriage

STOP = os.path.join(core.ROOT, "data", "STOP")


def setup(cfg):
    m = cfg["model"]
    llm = core.LLM(m["base_url"], m["name"], os.environ.get(m.get("api_key_env", ""), "none"))
    j = cfg.get("judge_model")
    proposer = core.LLM(j["base_url"], j["name"], os.environ.get(j.get("api_key_env", ""), "none"),
                        temperature=0.7) if j else llm
    d = os.path.expanduser(cfg["bench"]["curl_data_dir"])
    bench = CurlTriage(d if os.path.isabs(d) else os.path.join(core.ROOT, d))
    ledger = core.Ledger(os.path.join(core.ROOT, cfg.get("ledger", "data/ledger.jsonl")))
    return llm, proposer, bench, ledger


def splits(cfg, bench):
    r = cfg["rules"]
    return core.split(bench.items(), r["holdout_frac"], r["split_seed"], bench.groups)


def provenance(cfg, cat, bench, llm):
    return dict(code=core.code_version(), model=llm.model, catalog=core.sha(cat["tools"]),
                data=bench.data_hash(), prompt=bench.prompt_hash(), rules=core.sha(cfg["rules"]))


def tried_chains(ledger, cat):
    """A chain counts as tried only if none of its tools changed since it was tried."""
    h = core.tool_hashes(cat)
    done = set()
    for e in ledger.entries("proposal"):
        if all(e.get("tool_hashes", {}).get(t) == h[t] for t in e["chain"]):
            done.add(tuple(e["chain"]))
    return done


def dev_eval(cfg, cat, llm, bench, ledger, name, chain, instruction, rng):
    dev, _ = splits(cfg, bench)
    n = cfg["bench"].get("n_items")
    items = rng.sample(dev, n) if n and n < len(dev) else dev
    rows = core.evaluate(llm, bench, items, instruction, cfg["rules"].get("repeats", 1))
    res = core.summarize(rows, bench.critical_label)
    dec = core.decide(res, cfg["rules"], "dev")
    ledger.add("dev_result", name=name, chain=chain, instruction=instruction, decision=dec, **res,
               provenance=provenance(cfg, cat, bench, llm), rows=rows)
    print(f"[DEV] {name}: base {res['base_acc']:.2f} tool {res['tool_acc']:.2f} p={res['p_value']:.3f} "
          f"missed real {res['base_missed_critical']}->{res['tool_missed_critical']} "
          f"(upper95 increase {res['miss_rate_increase_upper95']:+.2f}) unparsed {res['unparsed']} "
          f"-> {'CANDIDATE' if dec['passed'] else 'no'}")
    return res, dec


def one_round(cfg, cat, llm, proposer, bench, ledger, rng):
    pool = [c for c in core.candidates(cat, cfg.get("max_chain", 3)) if tuple(c) not in tried_chains(ledger, cat)]
    if not pool:
        print("every candidate has been tried for the current catalog")
        return False
    chain = rng.choice(pool)
    spec, raw = core.propose(proposer, cat, chain)
    th = core.tool_hashes(cat)
    ledger.add("proposal", chain=chain, ok=spec is not None, spec=spec, raw=raw[-3000:],
               tool_hashes={t: th[t] for t in chain}, model=proposer.model)
    if spec:
        res, dec = dev_eval(cfg, cat, llm, bench, ledger, spec.get("name", "?"), chain, spec["instruction"], rng)
        if dec["passed"] and cfg.get("notify_candidates", False):
            core.notify(cfg, "DEV candidate (not confirmed)",
                        f"{' -> '.join(chain)}: accuracy {res['base_acc']:.2f}->{res['tool_acc']:.2f} "
                        f"on {res['n']} DEV items, p={res['p_value']:.3f}. Exploratory; needs holdout.")
    return True


def confirm(cfg, cat, llm, bench, ledger, name):
    used = len(ledger.entries("holdout_result"))
    budget = cfg["rules"]["holdout_budget"]
    if used >= budget:
        sys.exit(f"holdout budget spent ({used}/{budget}); new held-out data is needed")
    cands = [e for e in ledger.entries("dev_result") if e["name"] == name and e["decision"]["passed"]]
    if not cands:
        sys.exit(f"{name} is not a DEV candidate")
    c = cands[-1]
    _, hold = splits(cfg, bench)
    rows = core.evaluate(llm, bench, hold, c["instruction"], cfg["rules"].get("repeats", 1))
    res = core.summarize(rows, bench.critical_label)
    dec = core.decide(res, cfg["rules"], "holdout")
    ledger.add("holdout_result", name=name, chain=c["chain"], use=used + 1, budget=budget, decision=dec, **res,
               provenance=provenance(cfg, cat, bench, llm), rows=rows)
    msg = (f"{name}: holdout accuracy {res['base_acc']:.2f}->{res['tool_acc']:.2f} on {res['n']} items, "
           f"p={res['p_value']:.4f} (needs < {dec['alpha']:.4f}), missed real "
           f"{res['base_missed_critical']}->{res['tool_missed_critical']}; holdout use {used + 1}/{budget}")
    core.notify(cfg, "CONFIRMED" if dec["passed"] else "Not confirmed", msg)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["candidates", "pilot", "once", "loop", "confirm"])
    ap.add_argument("--config", default=os.path.join(core.ROOT, "config.toml"))
    ap.add_argument("--tool"); ap.add_argument("--name"); ap.add_argument("--yes", action="store_true")
    a = ap.parse_args()
    cat = core.load_catalog()
    if a.cmd == "candidates":
        try:
            for c in core.candidates(cat):
                print(" -> ".join(c))
        except BrokenPipeError:
            pass
        return
    cfg = tomllib.load(open(a.config, "rb"))
    llm, proposer, bench, ledger = setup(cfg)
    rng = random.Random(cfg.get("seed", 0))
    if a.cmd == "pilot":
        t = cat["tools"][a.tool]
        instr = f"{a.tool}: {t.get('question') or t.get('does')} Test: {t.get('test', '')}".strip()
        dev_eval(cfg, cat, llm, bench, ledger, a.tool, [a.tool], instr, rng)
    elif a.cmd == "once":
        one_round(cfg, cat, llm, proposer, bench, ledger, rng)
    elif a.cmd == "confirm":
        if not a.yes:
            sys.exit("confirm spends one holdout use; rerun with --yes")
        confirm(cfg, cat, llm, bench, ledger, a.name)
    else:
        lim = cfg["limits"]
        rounds, errors, day = 0, 0, datetime.date.today()
        while not os.path.exists(STOP):
            if datetime.date.today() != day:
                rounds, day = 0, datetime.date.today()
            if rounds >= lim["max_rounds_per_day"]:
                time.sleep(600); continue
            try:
                more = one_round(cfg, core.load_catalog(), llm, proposer, bench, ledger, rng)
                rounds, errors = rounds + 1, 0
            except Exception as e:
                errors += 1
                ledger.add("error", error=f"{type(e).__name__}: {e}"[:500])
                if errors >= lim["max_consecutive_errors"]:
                    core.notify(cfg, "Engine stopped", f"{errors} errors in a row; see ledger")
                    break
                time.sleep(60); continue
            if not more:
                time.sleep(lim.get("idle_sleep_s", 3600))
        print("stopped")


if __name__ == "__main__":
    main()
