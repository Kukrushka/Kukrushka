"""Audit round 4: negative categories, all 15 split components with their links, typed-group totals
(overlapping, not additive), absolute year-rule thresholds. Writes audit/out/round4.json and
audit/out/split_components.md.

Run: python3 audit/audit_round4.py
"""
import collections, json, math, os, sys, tomllib
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "engine"))
import core, run, bench_curl
from bench_curl import CurlTriage


def main():
    cfg = tomllib.load(open(os.path.join(ROOT, "config.example.toml"), "rb"))
    bench = CurlTriage(os.path.join(ROOT, "..", "verify-layer", "data"))
    items = bench.items(); byid = {i["id"]: i for i in items}
    dev, hold = run.splits(cfg, bench)
    side = {i["id"]: "DEV" for i in dev} | {i["id"]: "HOLDOUT" for i in hold}
    res = {}
    res["categories"] = {part: dict(collections.Counter(i["category"] for i in p))
                         for part, p in (("all", items), ("dev", dev), ("holdout", hold))}
    res["disputed"] = [dict(id=i["id"], category=i["category"], side=side[i["id"]]) for i in items if i["disputed"]]
    tg, reasons = core.typed_groups(items, cfg["rules"]["jaccard_min"], bench_curl.MANUAL_LINKS)
    res["typed_totals_overlapping_not_additive"] = {
        k: dict(groups=len(set(v.values())), items=len(v)) for k, v in tg.items()}
    res["items_in_more_than_one_kind"] = sum(
        1 for i in items if sum(i["id"] in tg[k] for k in ("duplicate_group", "issue_group", "author_group")) > 1)
    comps = collections.defaultdict(list)
    for i, g in tg["split_group"].items():
        comps[g].append(i)
    lines = ["| # | Size | Part | Real/slop | Authors | Members | Links other than author |", "|---|---|---|---|---|---|---|"]
    res["split_components"] = []
    for n, m in enumerate(sorted(comps.values(), key=lambda x: (-len(x), min(x))), 1):
        ms = set(m)
        links = [f"{a}-{b}: {'; '.join(v)}" for (a, b), v in reasons.items() if a in ms and b in ms]
        sides = sorted({side[x] for x in m})
        lab = collections.Counter(byid[x]["label"] for x in m)
        reps = sorted({byid[x]["reporter"] for x in m})
        res["split_components"].append(dict(n=n, size=len(m), sides=sides, labels=dict(lab), reporters=reps,
                                            ids=sorted(m), links=links))
        lines.append(f"| {n} | {len(m)} | {'/'.join(sides)} | {lab['real']}/{lab['slop']} | {', '.join(reps)} | "
                     f"{', '.join(sorted(m))} | {'<br>'.join(links) or 'same author only'} |")
    res["singletons"] = dict(dev=sum(1 for i in dev if i["id"] not in tg["split_group"]),
                             holdout=sum(1 for i in hold if i["id"] not in tg["split_group"]))
    res["reconciliation"] = dict(components=len(comps), items_in_components=len(tg["split_group"]),
                                 dev=len(dev), holdout=len(hold), check=(sum(len(m) for m in comps.values())
                                 + res["singletons"]["dev"] + res["singletons"]["holdout"]) == len(items))
    open(os.path.join(ROOT, "audit", "out", "split_components.md"), "w").write("\n".join(lines) + "\n")
    yr = core.year_rule(dev)
    correct = sum(yr(i["year"]) == i["label"] for i in hold)
    n = len(hold); need = math.ceil(round((correct / n + cfg["rules"]["min_effect"]) * n, 9))
    res["year_rule_holdout_threshold"] = dict(year_rule_correct=correct, n=n, acc=round(correct / n, 4),
                                              min_effect=cfg["rules"]["min_effect"], tool_needs_at_least=need,
                                              gain_at_need=round((need - correct) / n, 4),
                                              gain_one_less=round((need - 1 - correct) / n, 4))
    json.dump(res, open(os.path.join(ROOT, "audit", "out", "round4.json"), "w"), indent=1)
    return res


if __name__ == "__main__":
    r = main()
    for k in ("categories", "disputed", "typed_totals_overlapping_not_additive", "items_in_more_than_one_kind",
              "singletons", "reconciliation", "year_rule_holdout_threshold"):
        print(k, json.dumps(r[k]))
    for c in r["split_components"]:
        print(c["n"], c["size"], c["sides"], c["labels"], c["reporters"][:3], len(c["links"]))
