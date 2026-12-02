"""Run the engine. Rules: PROTOCOL.md and config [rules]. Order of use:

  python3 engine/run.py candidates                 # L1: write audit/out/candidates_*.csv with reasons
  python3 engine/run.py smoke                      # L3a: real model, 4 fixed DEV items; must pass first
  python3 engine/run.py pilot --tool PARADOX       # L3b: none vs CHECKLIST vs tool on DEV (contract tools only)
  python3 engine/run.py once | loop                # L3b: discovery on DEV only, within [limits]; stop: touch data/STOP
  python3 engine/run.py confirm --name PARADOX --yes   # L4: one holdout attempt for a frozen candidate

Nothing here touches the holdout except `confirm`.
"""
import argparse, csv, datetime, itertools, json, math, os, random, sys, time, tomllib, urllib.request
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "catalog"))
import core, contracts
from bench_curl import CurlTriage

STOP = os.path.join(core.ROOT, "data", "STOP")
CONDS = ("none", "checklist", "tool", "year_rule")   # year_rule: metadata baseline, no model call


LOCAL_HOSTS = {"127.0.0.1", "localhost", "::1"}


def check_local(cfg):
    """Reports and raw answers must stay on this machine unless the config says otherwise, explicitly."""
    from urllib.parse import urlparse
    for key in ("model", "judge_model"):
        m = cfg.get(key)
        if m and urlparse(m["base_url"]).hostname not in LOCAL_HOSTS and not m.get("allow_remote", False):
            sys.exit(f"[{key}] base_url {m['base_url']} is not local; set allow_remote = true only on purpose")


def setup(cfg):
    check_local(cfg)
    m = cfg["model"]
    llm = core.LLM(m["base_url"], m["name"], os.environ.get(m.get("api_key_env", ""), "none"), cfg.get("generation"))
    j = cfg.get("judge_model")
    proposer = core.LLM(j["base_url"], j["name"], os.environ.get(j.get("api_key_env", ""), "none"),
                        dict(temperature=0.7)) if j else llm
    d = os.path.expanduser(cfg["bench"]["curl_data_dir"])
    bench = CurlTriage(d if os.path.isabs(d) else os.path.join(core.ROOT, d), mask_time=cfg["bench"].get("mask_time", False))
    ledger = core.Ledger(os.path.join(core.ROOT, cfg.get("ledger", "data/ledger.jsonl")))
    return llm, proposer, bench, ledger


FREEZE = os.path.join(core.ROOT, "FREEZE.json")
ADDENDUM = os.path.join(core.ROOT, "ADDENDUM.json")


def addendum():
    return json.load(open(ADDENDUM)) if os.path.exists(ADDENDUM) else {}


def write_addendum_field(key, value, why):
    """Write-once fields fixed before the holdout is used; each carries a timestamp and its basis."""
    a = addendum()
    if key in a:
        sys.exit(f"ADDENDUM.json already fixes {key} = {a[key]['value']}; it cannot change")
    a[key] = dict(value=value, fixed=time.strftime("%Y-%m-%dT%H:%M:%S"), basis=why)
    json.dump(a, open(ADDENDUM, "w"), indent=1)
    print(f"fixed {key} = {value}")


def frozen():
    return json.load(open(FREEZE)) if os.path.exists(FREEZE) else None


def splits(cfg, bench):
    """DEV/HOLDOUT. If FREEZE.json exists, the holdout must equal the frozen list exactly; any change to
    data, grouping, rules or split code that would move a single report refuses to run."""
    dev, hold = _splits(cfg, bench)
    fz = frozen()
    if fz and not getattr(bench, "is_fake", False):
        ids = sorted(i["id"] for i in hold)
        if ids != fz["holdout_ids"]:
            sys.exit("HOLDOUT differs from FREEZE.json: the frozen holdout may not change; revert the change "
                     "or declare a new, independent test set")
    return dev, hold


def _splits(cfg, bench):
    r, items = cfg["rules"], bench.items()
    import bench_curl
    groups, _ = core.find_groups(items, r["jaccard_min"], bench_curl.MANUAL_LINKS)
    return core.split(items, r["holdout_frac"], r["split_seed"], groups, r["max_group_in_holdout"])


def provenance(cfg, cat, bench, llm):
    return dict(code=core.code_version(), model=llm.model, model_version=cfg["model"].get("version", "UNKNOWN"),
                endpoint=llm.base_url,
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


def outbound_probe(targets=(("1.1.1.1", 443), ("8.8.8.8", 53), ("9.9.9.9", 443)), timeout=3):
    """DIAGNOSTIC ONLY. Tries 3 TCP connections and 1 UDP DNS query to public addresses from this process.
    Reaching any of them means outbound traffic is NOT blocked. Not reaching them is evidence, not proof: other processes (e.g. the model server
    under another user) may have different rules. The firewall rule in OPERATIONS.md is the actual control."""
    import socket
    reached = []
    for host, port in targets:
        try:
            with socket.create_connection((host, port), timeout=timeout):
                reached.append(f"{host}:{port}")
        except OSError:
            pass
    try:   # UDP DNS query for example.com to a public resolver
        q = b"\x12\x34\x01\x00\x00\x01\x00\x00\x00\x00\x00\x00\x07example\x03com\x00\x00\x01\x00\x01"
        u = socket.socket(socket.AF_INET, socket.SOCK_DGRAM); u.settimeout(timeout)
        u.sendto(q, ("8.8.8.8", 53)); u.recvfrom(512); reached.append("udp 8.8.8.8:53")
        u.close()
    except OSError:
        pass
    return reached


def cmd_smoke(cfg, cat, llm, bench, ledger):
    prov = provenance(cfg, cat, bench, llm)
    reached = outbound_probe()
    offline_ok = not reached or not cfg.get("require_offline", True)
    if not offline_ok:
        ledger.add("smoke", passed=False, reason="outbound traffic reachable", reached=reached, provenance=prov)
        sys.exit(f"outbound traffic is reachable ({reached}); block it (OPERATIONS.md) or set require_offline = false")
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
               outbound_reached=reached, provenance=prov)
    print(json.dumps(dict(passed=passed, endpoint=llm.base_url, model=llm.model, outbound_reached=reached, checks=checks,
                          seconds=round(time.time() - t0, 1)), indent=1))
    print("note: smoke checks connection, answer format, repeatability and checklist schema on 4 items; "
          "it is NOT evidence of accuracy or of any tool's value")


RAW_DIR = os.path.join(core.ROOT, "data", "raw")


def open_run(ledger, key):
    """Return (run_id, done_calls, lost_calls). Reuses an interrupted run with the same key, else starts a
    new one. lost_calls = calls marked 'started' with no saved answer (answer may have been lost)."""
    started = {e["run_id"]: e for e in ledger.entries("run_start") if e["key"] == key}
    finished = {e["run_id"] for e in ledger.entries("run_complete")}
    for rid in started:
        if rid not in finished:
            done, started, errored = {}, set(), set()
            path = os.path.join(RAW_DIR, f"{rid}.jsonl")
            if os.path.exists(path):
                for l in open(path):
                    try:
                        c = json.loads(l)
                    except ValueError:          # a torn last line after a crash
                        continue
                    k = (c["item"], c["condition"], c["repeat"])
                    if c["status"] == "started":
                        started.add(k)
                    elif c["status"] == "ok":
                        done[k] = (c["label"], c["raw"], c["check"])
                    elif c["status"] == "error":
                        errored.add(k)          # known failure, no answer existed: a plain retry, not a lost answer
            lost = started - set(done) - errored
            print(f"resuming run {rid}: {len(done)} answers recorded, {len(lost)} started without a saved answer")
            return rid, done, lost
    rid = time.strftime("%Y%m%dT%H%M%S") + "-" + core.sha([key, time.time()])[:6]
    ledger.add("run_start", run_id=rid, key=key)
    return rid, {}, set()


def journal_for(rid):
    os.makedirs(RAW_DIR, exist_ok=True)
    path = os.path.join(RAW_DIR, f"{rid}.jsonl")
    def write(entry):
        new = not os.path.exists(path)
        with open(path, "a") as f:
            f.write(json.dumps(dict(t=time.strftime("%Y-%m-%dT%H:%M:%S"), run_id=rid, **entry), ensure_ascii=False) + "\n")
            f.flush(); os.fsync(f.fileno())
        if new:
            os.chmod(path, 0o600)
    return write


def run_conditions(cfg, cat, llm, bench, ledger, items, name, chain, tool_instr, stage, seed):
    instr = dict(none=None, checklist=contracts.instruction("CHECKLIST"), tool=tool_instr)
    prov = provenance(cfg, cat, bench, llm)
    key = core.sha(dict(name=name, stage=stage, instr=instr, prov=prov, items=[i["id"] for i in items], seed=seed))
    rid, done, lost = open_run(ledger, key)
    rows = core.evaluate(llm, bench, items, instr, cfg["rules"].get("repeats", 1), seed, journal_for(rid), done, lost)
    dev_part, _ = splits(cfg, bench)
    yr = core.year_rule(dev_part)                     # always learned on DEV, also when scoring the holdout
    for r in rows:
        r["year_rule"] = yr(r["year"])
    summ = core.summarize(rows, bench.critical_label, CONDS)
    primary = core.compare(rows, "tool", "checklist", bench.critical_label)
    recall = core.compare_recall(rows, "tool", "checklist", bench.critical_label)
    secondary = core.compare(rows, "tool", "none", bench.critical_label)
    vs_year = core.compare(rows, "tool", "year_rule", bench.critical_label)
    ym = {r["id"] for r in core.year_matched(items, seed)}
    ym_rows = [r for r in rows if r["id"] in ym]
    ym_cmp = core.compare(ym_rows, "tool", "checklist", bench.critical_label) if ym_rows else None
    fixed = addendum().get("strongest_baseline", {}).get("value") if stage == "holdout" else None
    dec = core.decide(primary, recall, summ, cfg["rules"], stage, fixed)
    sb = dec["strongest_baseline"]
    vs_strongest = core.compare(rows, "tool", sb, bench.critical_label) if sb else None
    n = summ["n"]
    dec["needed_correct_to_beat_strongest"] = (math.ceil(round((summ["counts"][sb]["acc"] + cfg["rules"]["min_effect"]) * n, 9))
                                               if sb else None)
    dec["significant_vs_strongest"] = bool(vs_strongest and vs_strongest["only_cond_right"] > vs_strongest["only_ref_right"]
                                           and vs_strongest["p_value"] < dec["alpha_per_test"])
    dec["statement_vs_strongest"] = ("statistically better than the strongest baseline" if dec["significant_vs_strongest"]
                                     else "NOT statistically shown to be better than the strongest baseline")
    checks = [r["tool_contract"][0] or {} for r in rows]
    fmt = dict(schema_ok=sum(bool(c.get("ok")) for c in checks) / len(rows),
               reference_integrity=sum(c.get("reference_integrity") is True for c in checks) / len(rows),
               content_overlap=sum(c.get("content_overlap") is True for c in checks) / len(rows),
               grounded_mean=(lambda g: sum(g) / len(g) if g else None)([c["grounded"] for c in checks if c.get("grounded") is not None]))
    has_contract = name in contracts.CONTRACTS
    # manipulation check, not a success criterion: if the model did not run the tool's steps, an effect
    # (or its absence) cannot be attributed to the tool
    dec["manipulation_check"] = (fmt["schema_ok"] >= cfg["rules"]["min_contract_ok"]) if has_contract else False
    dec["contract"] = "present" if has_contract else "MISSING: write a contract before a pilot or confirmation"
    dec["passed"] = dec["passed"] and has_contract and dec["manipulation_check"]
    dec["screen_only"] = not has_contract and stage == "dev"
    slim = [{k: (core.sha(v) if k.endswith("_raw") else v) for k, v in r.items()} for r in rows]   # raw text stays in data/raw
    out = dict(run_id=rid, name=name, chain=chain, instruction=tool_instr, stage=stage, decision=dec, summary=summ,
               primary=primary, recall=recall, secondary=secondary, vs_year_rule=vs_year, vs_strongest=vs_strongest,
               year_matched=ym_cmp, format=fmt,
               provenance=prov, rows=slim)
    out["retried_after_lost_answer"] = [r["id"] for r in rows if r.get("retried_after_lost_answer")]
    ledger.add(f"{stage}_result", **out)
    ledger.add("run_complete", run_id=rid)
    c, t = summ["counts"], recall["table"] if recall else {}
    print(f"[{stage.upper()} {rid}] {name} on {summ['n']} items: correct none {c['none']['correct']} | checklist "
          f"{c['checklist']['correct']} | year_rule {c['year_rule']['correct']} | tool {c['tool']['correct']}; "
          f"strongest baseline {dec['strongest_baseline']}; tool-checklist {primary['acc_diff']:+.3f} "
          f"CI95 [{primary['acc_diff_ci95'][0]:+.3f},{primary['acc_diff_ci95'][1]:+.3f}] p={primary['p_value']:.4f} "
          f"(alpha {dec['alpha_per_test']:.3f}); real: {t}; recall diff CI95 "
          f"{tuple(round(x, 3) for x in recall['recall_diff_ci95_two_sided']) if recall else '-'} -> {dec['recall_status']}; "
          f"schema {fmt['schema_ok']:.0%} reference integrity {fmt['reference_integrity']:.0%} -> {'PASS' if dec['passed'] else 'no'}")
    return out


def cmd_purge_raw(days):
    """Retention: delete raw-answer files of COMPLETED runs older than `days`. The ledger keeps hashes."""
    if not os.path.isdir(RAW_DIR):
        return
    cutoff = time.time() - days * 86400
    for f in os.listdir(RAW_DIR):
        p = os.path.join(RAW_DIR, f)
        if os.path.getmtime(p) < cutoff:
            os.remove(p); print("removed", f)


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
    fz = frozen()
    if not fz:
        sys.exit("no FREEZE.json: freeze the protocol (audit/freeze.py) before any holdout use")
    ad = addendum()
    if "strongest_baseline" not in ad:
        sys.exit("ADDENDUM.json has no strongest_baseline: choose it on DEV with `select-baseline` first")
    if bench.mask_time != ad["primary_mask_time"]["value"]:
        sys.exit("only the pre-specified primary variant (ADDENDUM primary_mask_time) may be scored on the holdout")
    if core.sha(cfg["rules"]) != fz["rules_hash"]:
        sys.exit("rules differ from FREEZE.json; the holdout may only be used under the frozen rules")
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
                f"(alpha {rec['decision']['alpha_per_test']:.3f}); recall: {rec['decision']['recall_status']}; "
                f"holdout use {len(prev) + 1}/{budget}")


def cmd_select_baseline(ledger):
    """Choose the strongest baseline from DEV pilot results only (pooled over all contract-tool pilot runs on
    the primary variant), then fix it in ADDENDUM.json. The holdout is not read."""
    ad = addendum()
    if "primary_mask_time" not in ad:
        sys.exit("ADDENDUM.json must fix primary_mask_time first")
    runs = [e for e in ledger.entries("dev_result") if e["name"] in contracts.CONTRACTS
            and e["provenance"]["mask_time"] == ad["primary_mask_time"]["value"]]
    if not runs:
        sys.exit("no DEV pilot results for the primary variant yet")
    pooled = {}
    for e in runs:
        for k in ("none", "checklist", "year_rule"):
            c = e["summary"]["counts"][k]
            pooled.setdefault(k, [0, 0]); pooled[k][0] += c["correct"]; pooled[k][1] += e["summary"]["n"]
    acc = {k: v[0] / v[1] for k, v in pooled.items()}
    best = max(acc, key=acc.get)
    write_addendum_field("strongest_baseline", best,
                         f"highest pooled DEV accuracy over {len(runs)} pilot runs: "
                         + ", ".join(f"{k} {v:.3f}" for k, v in acc.items()))


def cmd_report(ledger, run_id):
    """Readable report of one finished DEV run: confusion per condition, by category and year, paired
    comparisons with intervals, model calls and time. Statements about meaning or transfer stay UNKNOWN."""
    res = [e for e in ledger.entries() if e.get("run_id") == run_id and e["kind"].endswith("_result")]
    if not res:
        sys.exit(f"no finished result for run {run_id}")
    e = res[-1]
    calls = [json.loads(l) for l in open(os.path.join(RAW_DIR, f"{run_id}.jsonl"))] if os.path.exists(
        os.path.join(RAW_DIR, f"{run_id}.jsonl")) else []
    done = [c for c in calls if c["status"] in ("ok", "error")]
    L = [f"# {e['stage'].upper()} run {run_id}: {e['name']}", "",
         f"model {e['provenance']['model']} ({e['provenance']['model_version']}) at {e['provenance']['endpoint']}; "
         f"mask_time={e['provenance']['mask_time']}; code {e['provenance']['code']}", "",
         f"model calls {len(done)} (errors {sum(c['status'] == 'error' for c in done)}, retries after lost answer "
         f"{sum(bool(c.get('retry_after_lost_answer')) for c in done)}), model time {sum(c.get('seconds', 0) for c in done):.0f} s", "",
         "| condition | correct / n | accuracy (95% Wilson) | TP | FN | FP | TN | unparsed |", "|---|---|---|---|---|---|---|---|"]
    n = e["summary"]["n"]
    for k, c in e["summary"]["counts"].items():
        m = c["confusion"]
        L.append(f"| {k} | {c['correct']} / {n} | {c['acc']:.3f} ({c['acc_ci95'][0]:.3f}-{c['acc_ci95'][1]:.3f}) | "
                 f"{m['tp']} | {m['fn']} | {m['fp']} | {m['tn']} | {c['unparsed']} |")
    L += ["", "| category | n | " + " | ".join(e["summary"]["counts"]) + " |", "|---|---|" + "---|" * len(e["summary"]["counts"])]
    for g, v in sorted(e["summary"]["by_category"].items()):
        L.append(f"| {g} | {v['n']} | " + " | ".join(str(v[k]) for k in e["summary"]["counts"]) + " |")
    L += ["", "| year | n | " + " | ".join(e["summary"]["counts"]) + " |", "|---|---|" + "---|" * len(e["summary"]["counts"])]
    for y, v in sorted(e["summary"]["by_year"].items()):
        L.append(f"| {y} | {v['n']} | " + " | ".join(str(v[k]) for k in e["summary"]["counts"]) + " |")
    L += ["", "| comparison | only tool right | only ref right | accuracy diff (95% CI) | exact McNemar p |", "|---|---|---|---|---|"]
    for key, label in (("primary", "primary"), ("vs_year_rule", "year rule"), ("vs_strongest", "strongest baseline"),
                       ("secondary", "secondary")):
        c = e.get(key)
        if c:
            L.append(f"| tool vs {c['ref']} ({label}) | {c['only_cond_right']} | {c['only_ref_right']} | {c['acc_diff']:+.3f} "
                     f"({c['acc_diff_ci95'][0]:+.3f}, {c['acc_diff_ci95'][1]:+.3f}) | {c['p_value']:.4f} |")
    r = e.get("recall")
    if r:
        L += ["", f"real reports (n={r['n_critical']}): {r['table']}; recall diff {r['recall_diff']:+.3f} "
                  f"(95% CI {r['recall_diff_ci95_two_sided'][0]:+.3f}, {r['recall_diff_ci95_two_sided'][1]:+.3f}); "
                  f"p={r['p_value_exact_mcnemar']:.4f}"]
    d = e["decision"]
    L += ["", f"decision: {'candidate' if d['passed'] else 'not a candidate'}; strongest baseline {d['strongest_baseline']}; "
              f"{d['statement_vs_strongest']}; recall: {d['recall_status']}; format {e['format']}",
          "", "UNKNOWN: whether the tool's steps are semantically correct; whether any effect transfers to new data, "
              "other authors, future reports or other projects."]
    print("\n".join(L))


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
    ap.add_argument("cmd", choices=["candidates", "smoke", "pilot", "once", "loop", "confirm", "purge-raw",
                                    "select-baseline", "report"])
    ap.add_argument("--run-id")
    ap.add_argument("--days", type=int, default=90)
    ap.add_argument("--config", default=os.path.join(core.ROOT, "config.toml"))
    ap.add_argument("--tool"); ap.add_argument("--name"); ap.add_argument("--yes", action="store_true")
    a = ap.parse_args()
    cat = core.load_catalog()
    if a.cmd == "candidates":
        return cmd_candidates(cat)
    if a.cmd == "purge-raw":
        return cmd_purge_raw(a.days)
    if a.cmd in ("select-baseline", "report"):
        cfg = tomllib.load(open(a.config if os.path.exists(a.config) else os.path.join(core.ROOT, "config.example.toml"), "rb"))
        ledger = core.Ledger(os.path.join(core.ROOT, cfg.get("ledger", "data/ledger.jsonl")))
        return cmd_select_baseline(ledger) if a.cmd == "select-baseline" else cmd_report(ledger, a.run_id)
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
