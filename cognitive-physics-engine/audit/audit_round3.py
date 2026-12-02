"""Audit round 3: typed groups (duplicate / issue / author) and their split, label provenance,
holdout scope and baselines on the current holdout, Newcombe edge cases. Uses the engine's code.
Writes audit/out/round3.json and audit/out/groups_typed.csv.

Run: python3 audit/audit_round3.py
"""
import collections, csv, json, os, sys, tomllib
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "engine"))
import core, run, bench_curl
from bench_curl import CurlTriage
DATA = os.path.join(ROOT, "..", "verify-layer", "data")


def confusion(truth, pred, pos="real"):
    tp = sum(t == pos and p == pos for t, p in zip(truth, pred)); fn = sum(t == pos and p != pos for t, p in zip(truth, pred))
    fp = sum(t != pos and p == pos for t, p in zip(truth, pred)); tn = len(truth) - tp - fn - fp
    rec = tp / (tp + fn) if tp + fn else None; spec = tn / (tn + fp) if tn + fp else None
    return dict(n=len(truth), tp=tp, fn=fn, fp=fp, tn=tn, accuracy=round((tp + tn) / len(truth), 3),
                recall=round(rec, 3) if rec is not None else None, specificity=round(spec, 3) if spec is not None else None,
                balanced_accuracy=round((rec + spec) / 2, 3) if rec is not None and spec is not None else None)


def main():
    cfg = tomllib.load(open(os.path.join(ROOT, "config.example.toml"), "rb"))
    bench = CurlTriage(DATA)
    items = bench.items()
    byid = {i["id"]: i for i in items}
    dev, hold = run.splits(cfg, bench)
    side = {i["id"]: "DEV" for i in dev} | {i["id"]: "HOLDOUT" for i in hold}
    tg, reasons = core.typed_groups(items, cfg["rules"]["jaccard_min"], bench_curl.MANUAL_LINKS)
    res = {"split": dict(dev=len(dev), holdout=len(hold),
                         dev_labels=dict(collections.Counter(i["label"] for i in dev)),
                         holdout_labels=dict(collections.Counter(i["label"] for i in hold)))}

    # typed groups and reconciliation
    for kind in ("duplicate_group", "issue_group", "author_group", "split_group"):
        comp = collections.defaultdict(list)
        for i, g in tg[kind].items():
            comp[g].append(i)
        res[kind] = dict(groups=len(comp), items=len(tg[kind]),
                         by_side=dict(collections.Counter(side[i] for i in tg[kind])),
                         list=[dict(ids=sorted(m), size=len(m), sides=sorted({side[x] for x in m}),
                                    labels=dict(collections.Counter(byid[x]["label"] for x in m)),
                                    reporters=sorted({byid[x]["reporter"] for x in m}))
                               for m in sorted(comp.values(), key=len, reverse=True)])
    res["reasons_non_author"] = [dict(pair=list(k), why=v) for k, v in reasons.items()]
    res["split_groups_crossing_sides"] = sum(len(g["sides"]) > 1 for g in res["split_group"]["list"])
    with open(os.path.join(ROOT, "audit", "out", "groups_typed.csv"), "w", newline="") as f:
        w = csv.writer(f); w.writerow(["id", "label", "year", "reporter", "side", "duplicate_group", "issue_group",
                                       "author_group", "split_group"])
        for i in items:
            w.writerow([i["id"], i["label"], i["year"], i["reporter"], side[i["id"]]] +
                       [tg[k].get(i["id"], "") for k in ("duplicate_group", "issue_group", "author_group", "split_group")])

    # label provenance: an independent consistency check against HackerOne's own closing state
    labels = json.load(open(os.path.join(DATA, "labels.json")))
    sub = collections.Counter()
    for x in labels:
        r = json.load(open(os.path.join(DATA, "reports", f"{x['id']}.json")))
        sub[f"{x['label']} / {r.get('state')} / {r.get('substate')}"] += 1
    res["label_vs_hackerone_substate"] = dict(sub)
    res["mixed_label_issue_pair"] = []
    for a, b, why in bench_curl.MANUAL_LINKS:
        for x in (a, b):
            r = json.load(open(os.path.join(DATA, "reports", f"{x}.json")))
            res["mixed_label_issue_pair"].append(dict(id=x, label=byid[x]["label"], substate=r.get("substate"),
                                                      cve_ids=r.get("cve_ids"), title=r.get("title"), link=why))

    # holdout scope and baselines on the current holdout (model conditions: UNKNOWN)
    yr = core.year_rule(dev)
    truth = [i["label"] for i in hold]
    res["holdout_baselines"] = dict(
        year_rule=confusion(truth, [yr(i["year"]) for i in hold]),
        majority_real=confusion(truth, ["real"] * len(hold)),
        author_rule="equals majority_real: no holdout author appears in DEV",
        none_checklist_tool="UNKNOWN: model not run", masked_variant="UNKNOWN: model not run")
    rep_n = collections.Counter(i["reporter"] for i in items)
    res["holdout_scope"] = dict(
        target="reports by authors not seen in DEV, each author contributing at most 2 holdout reports",
        authors_in_holdout=len({i["reporter"] for i in hold}),
        authors_shared_with_dev=len({i["reporter"] for i in hold} & {i["reporter"] for i in dev}),
        not_covered=["reports by prolific researchers (4 authors, 54 of 103 real reports, all in DEV)",
                     "future reports (after 2026-10) by any author",
                     "other projects than curl", "severity grading", "reports in languages other than English (none present)"],
        real_by_author_activity_holdout=dict(collections.Counter("1 report" if rep_n[i["reporter"]] == 1 else "2-3 reports"
                                                                 for i in hold if i["label"] == "real")))

    # Newcombe edge cases behind the fallback rule
    res["newcombe_edge_cases"] = dict(
        a31_b0_c0_d0=[round(x, 4) for x in core.newcombe_paired(31, 0, 0, 0)],
        a36_b0_c0_d34=[round(x, 4) for x in core.newcombe_paired(36, 0, 0, 34)],
        fallback_cp_0_31=round(core.cp_upper(0, 31), 4),
        rule="if b + c == 0 the interval is replaced by +-CP(0, n): Newcombe collapses to ~0 width when phi = 1 "
             "(both concordant cells filled) and gives +-0.110 when phi = 0; the fallback is conservative in both")
    json.dump(res, open(os.path.join(ROOT, "audit", "out", "round3.json"), "w"), indent=1)
    return res


if __name__ == "__main__":
    r = main()
    print(json.dumps({k: v for k, v in r.items() if k not in ("duplicate_group", "issue_group", "author_group", "split_group")}, indent=1))
    for k in ("duplicate_group", "issue_group", "author_group", "split_group"):
        print(k, {x: r[k][x] for x in ("groups", "items", "by_side")})
    print("split groups:", [(g["size"], g["sides"], g["labels"]) for g in r["split_group"]["list"]])
