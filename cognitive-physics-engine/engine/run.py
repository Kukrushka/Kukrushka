"""Run the engine. Rules: PROTOCOL.md and config [rules]. Order of use:

  python3 engine/run.py candidates                 # L1: write audit/out/candidates_*.csv with reasons
  python3 engine/run.py smoke                      # L3a: real model, 4 fixed DEV items; must pass first
  python3 engine/run.py pilot --tool PARADOX       # L3b: none vs CHECKLIST vs tool on DEV (contract tools only)
  python3 engine/run.py once | loop                # L3b: discovery on DEV only, within [limits]; stop: touch data/STOP
  python3 engine/run.py confirm --name PARADOX --yes   # L4: one holdout attempt for a frozen candidate

Nothing here touches the holdout except `confirm`.
"""
import argparse, csv, datetime, itertools, json, os, random, sys, time, tomllib, urllib.request
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "catalog"))
import core, contracts
from bench_curl import CurlTriage

STOP = os.path.join(core.ROOT, "data", "STOP")
CONDS = ("none", "checklist", "tool")


def setup(cfg):
    m = cfg["model"]
    llm = core.LLM(m["base_url"], m["name"], os.environ.get(m.get("api_key_env", ""), "none"), cfg.get("generation"))
    j = cfg.get("judge_model")
    proposer = core.LLM(j["base_url"], j["name"], os.environ.get(j.get("api_key_env", ""), "none"),
                        dict(temperature=0.7)) if j else llm
    d = os.path.expanduser(cfg["bench"]["curl_data_dir"])
    bench = CurlTriage(d if os.path.isabs(d) else os.path.join(core.ROOT, d), mask_time=cfg["bench"].get("mask_time", False))
    ledger = core.Ledger(os.path.join(core.ROOT, cfg.get("ledger", "data/ledger.jsonl")))
    return llm, proposer, bench, ledger


def splits(cfg, bench):
    r, items = cfg["rules"], bench.items()
    groups, _ = core.find_groups(items, r["jaccard_min"])
    return core.split(items, r["holdout_frac"], r["split_seed"], groups, r["max_group_in_holdout"])


def provenance(cfg, cat, bench, llm):
    return dict(code=core.code_version(), model=llm.model, model_version=cfg["model"].get("version", "UNKNOWN"),
                generation=llm.gen, catalog=core.sha(cat["tools"]), data=bench.data_hash(),
                prompt=bench.prompt_hash(), rules=core.sha(cfg["rules"]), mask_time=bench.mask_time)


def smoke_ok(ledger, prov):
    return any(e["passed"] and e["provenance"]["model"] == prov["model"] and e["provenance"]["code"] == prov["code"]
               for e in ledger.entries("smoke"))


# ------------------------------------------------------------------ commands
def cmd_candidates(cat):
    out = os.path.join(core.ROOT, "audit", "out"); os.makedirs(out, exist_ok=True)
    bases = core.search_bases(cat)
    summary = {}
    for k in (2, 3):
        rows = [(" -> ".join(c),) + core.classify_chain(cat, c) for c in itertools.permutations(bases, k)]
        with open(os.path.join(out, f"candidates_{'pairs' if k == 2 else 'triples'}.csv"), "w", newline="") as f:
            w = csv.writer(f); w.writerow(["chain", "status", "reason"]); w.writerows(rows)
        reasons = {}
        for _, s, r in rows:
            key = r if s == "new" else r.split(" ")[0] + " " + r.split(" ")[1]
            reasons[f"{s}: {key}"] = reasons.get(f"{s}: {key}", 0) + 1
        summary[f"ordered_{k}_chains"] = dict(total=len(rows), **reasons)
    summary["unordered_pairs_of_24"] = len(bases) * (len(bases) - 1) // 2
    print(json.dumps(summary, indent=1))
    json.dump(summary, open(os.path.join(out, "candidates_summary.json"), "w"), indent=1)


def cmd_smoke(cfg, cat, llm, bench, ledger):
    prov = provenance(cfg, cat, bench, llm)
    try:
        listing = json.load(urllib.request.urlopen(llm.base_url + "/models", timeout=30))
    except Exception as e:
        listing = f"UNKNOWN ({type(e).__name__})"
    dev, _ = splits(cfg, bench)
    pick = [x for x in sorted(dev, key=lambda i: i["id"]) if x["label"] == "real"][:2] + \
           [x for x in sorted(dev, key=lambda i: i["id"]) if x["label"] == "slop"][:2]
    checks, t0 = [], time.time()
    for it in pick:
        a = bench.predict(llm, it, None)
        b = bench.predict(llm, it, None)
        c = bench.predict(llm, it, contracts.instruction("CHECKLIST"))
        checks.append(dict(id=it["id"], parsed=a[0] != "unparsed" and b[0] != "unparsed" and c[0] != "unparsed",
                           repeat_same=a[0] == b[0], contract_ok=bool(c[2] and c[2]["ok"]), labels=[a[0], b[0], c[0]]))
    passed = all(x["parsed"] for x in checks) and all(x["repeat_same"] for x in checks) and \
             sum(x["contract_ok"] for x in checks) >= 3
    ledger.add("smoke", passed=passed, checks=checks, seconds=round(time.time() - t0, 1), model_listing=listing,
               provenance=prov)
    print(json.dumps(dict(passed=passed, checks=checks, seconds=round(time.time() - t0, 1)), indent=1))
    print("note: 4 items say nothing about accuracy; this only checks format, repeatability and contract output")


def run_conditions(cfg, cat, llm, bench, ledger, items, name, chain, tool_instr, stage, seed):
    instr = dict(none=None, checklist=contracts.instruction("CHECKLIST"), tool=tool_instr)
    rows = core.evaluate(llm, bench, items, instr, cfg["rules"].get("repeats", 1), seed)
    summ = core.summarize(rows, bench.critical_label, CONDS)
    primary = core.compare(rows, "tool", "checklist", bench.critical_label)
    secondary = core.compare(rows, "tool", "none", bench.critical_label)
    ym = {r["id"] for r in core.year_matched(items, seed)}
    ym_rows = [r for r in rows if r["id"] in ym]
    ym_cmp = core.compare(ym_rows, "tool", "checklist", bench.critical_label) if ym_rows else None
    dec = core.decide(primary, summ, cfg["rules"], stage)
    contract_rate = sum(bool(r["tool_contract"][0] and r["tool_contract"][0].get("ok")) for r in rows) / len(rows)
    has_contract = name in contracts.CONTRACTS
    dec["contract"] = (f"ok {contract_rate:.0%}" if has_contract else "MISSING: write a contract before a pilot or confirmation")
    dec["passed"] = dec["passed"] and has_contract and contract_rate >= cfg["rules"]["min_contract_ok"]
    dec["screen_only"] = not has_contract and stage == "dev"   # discovery screen; cannot become a candidate yet
    rec = dict(name=name, chain=chain, instruction=tool_instr, stage=stage, decision=dec, summary=summ,
               primary=primary, secondary=secondary, year_matched=ym_cmp, contract_ok_rate=contract_rate,
               provenance=provenance(cfg, cat, bench, llm), rows=rows)
    ledger.add(f"{stage}_result", **rec)
    c = summ["counts"]
    print(f"[{stage.upper()}] {name} on {summ['n']} items: correct none {c['none']['correct']} | checklist "
          f"{c['checklist']['correct']} | tool {c['tool']['correct']}; tool-checklist {primary['acc_diff']:+.3f} "
          f"CI95 [{primary['acc_diff_ci95'][0]:+.3f},{primary['acc_diff_ci95'][1]:+.3f}] p={primary['p_value']:.3f}; "
          f"real newly missed {primary['newly_missed']} caught {primary['newly_caught']} "
          f"(upper {primary['miss_increase_upper']:.2f}); recall: {dec['recall_noninferiority']}; "
          f"contract ok {contract_rate:.0%} -> {'PASS' if dec['passed'] else 'no'}")
    return rec


def cmd_pilot(cfg, cat, llm, bench, ledger, tool):
    if tool not in contracts.CONTRACTS:
        sys.exit(f"{tool} has no semantic contract in catalog/contracts.py; write one before a pilot")
    prov = provenance(cfg, cat, bench, llm)
    if not smoke_ok(ledger, prov):
        sys.exit("run `smoke` first for this model and code version")
    dev, _ = splits(cfg, bench)
    run_conditions(cfg, cat, llm, bench, ledger, dev, tool, [tool], contracts.instruction(tool), "dev", cfg.get("seed", 0))


def spec_instruction(spec):
    lines = [f"Tool {spec.get('name', 'PROPOSED')}: {spec.get('question', '')}"]
    for i, s in enumerate(spec["steps"], 1):
        lines.append(f"Step {i}: {s.get('does', '')}. Uses: {s.get('uses_from_previous', '')}. "
                     f"Output fields: {s.get('output_fields', '')}.")
    lines.append("Before the verdict line, output all step fields as one JSON object between <steps> and </steps>.")
    return "\n".join(lines)


def tried_chains(ledger, cat):
    h = core.tool_hashes(cat)
    return {tuple(e["chain"]) for e in ledger.entries("proposal")
            if all(e.get("tool_hashes", {}).get(t) == h[t] for t in e["chain"])}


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
        dev, _ = splits(cfg, bench)
        n = cfg["bench"].get("n_items") or len(dev)
        items = rng.sample(dev, min(n, len(dev)))
        run_conditions(cfg, cat, llm, bench, ledger, items, spec.get("name", "?"), chain, spec_instruction(spec),
                       "dev", rng.randint(0, 10 ** 6))
    return True


def cmd_confirm(cfg, cat, llm, bench, ledger, name):
    prov = provenance(cfg, cat, bench, llm)
    if name not in contracts.CONTRACTS:
        sys.exit("only tools with a semantic contract can be confirmed")
    prev = ledger.entries("holdout_result")
    budget = cfg["rules"]["holdout_budget"]
    if len(prev) >= budget:
        sys.exit(f"holdout budget spent ({len(prev)}/{budget}); new independent data is needed")
    frozen = ("code", "model", "model_version", "generation", "data", "prompt", "rules", "mask_time")
    if prev and any(prev[0]["provenance"][k] != prov[k] for k in frozen):
        ledger.add("holdout_contaminated", reason="setup changed after the holdout was first used",
                   before={k: prev[0]["provenance"][k] for k in frozen}, now={k: prov[k] for k in frozen})
        sys.exit("code, model, prompt, data or rules changed after the holdout was used: it now counts as "
                 "tuning data; a new independent test set is required")
    dev_hits = [e for e in ledger.entries("dev_result") if e["name"] == name and e["decision"]["passed"]
                and all(e["provenance"][k] == prov[k] for k in frozen) and e["instruction"] == contracts.instruction(name)]
    if not dev_hits:
        sys.exit(f"{name} has no passing DEV result with exactly the current frozen setup and instruction")
    if any(p["name"] == name for p in prev):
        sys.exit(f"{name} was already tested on this holdout; a second look is not allowed")
    _, hold = splits(cfg, bench)
    rec = run_conditions(cfg, cat, llm, bench, ledger, hold, name, [name], contracts.instruction(name), "holdout",
                         cfg.get("seed", 0))
    p = rec["primary"]
    core.notify(cfg, "CONFIRMED" if rec["decision"]["passed"] else "Not confirmed",
                f"{name} vs checklist on {rec['summary']['n']} holdout items: correct "
                f"{rec['summary']['counts']['checklist']['correct']}->{rec['summary']['counts']['tool']['correct']}, "
                f"diff CI95 [{p['acc_diff_ci95'][0]:+.2f},{p['acc_diff_ci95'][1]:+.2f}], p={p['p_value']:.4f} "
                f"(alpha {rec['decision']['alpha']:.3f}); recall: {rec['decision']['recall_noninferiority']}; "
                f"holdout use {len(prev) + 1}/{budget}")


def cmd_loop(cfg, llm, proposer, bench, ledger, rng):
    lim = cfg["limits"]
    if not smoke_ok(ledger, provenance(cfg, core.load_catalog(), bench, llm)):
        sys.exit("run `smoke` first for this model and code version")
    rounds, errors, day, calls_per_round = 0, 0, datetime.date.today(), 1 + 3 * (cfg["bench"].get("n_items") or 106)
    while not os.path.exists(STOP):
        if datetime.date.today() != day:
            rounds, day = 0, datetime.date.today()
        if rounds >= lim["max_rounds_per_day"] or rounds * calls_per_round >= lim["max_model_calls_per_day"]:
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


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["candidates", "smoke", "pilot", "once", "loop", "confirm"])
    ap.add_argument("--config", default=os.path.join(core.ROOT, "config.toml"))
    ap.add_argument("--tool"); ap.add_argument("--name"); ap.add_argument("--yes", action="store_true")
    a = ap.parse_args()
    cat = core.load_catalog()
    if a.cmd == "candidates":
        return cmd_candidates(cat)
    cfg = tomllib.load(open(a.config, "rb"))
    llm, proposer, bench, ledger = setup(cfg)
    rng = random.Random(cfg.get("seed", 0))
    if a.cmd == "smoke":
        cmd_smoke(cfg, cat, llm, bench, ledger)
    elif a.cmd == "pilot":
        cmd_pilot(cfg, cat, llm, bench, ledger, a.tool)
    elif a.cmd == "once":
        if not smoke_ok(ledger, provenance(cfg, cat, bench, llm)):
            sys.exit("run `smoke` first for this model and code version")
        one_round(cfg, cat, llm, proposer, bench, ledger, rng)
    elif a.cmd == "confirm":
        if not a.yes:
            sys.exit("confirm spends one holdout attempt; rerun with --yes")
        cmd_confirm(cfg, cat, llm, bench, ledger, a.name)
    else:
        cmd_loop(cfg, llm, proposer, bench, ledger, rng)


if __name__ == "__main__":
    main()
