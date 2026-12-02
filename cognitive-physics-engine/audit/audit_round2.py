"""Audit round 2: author shift and author baseline, per-year metrics for every baseline that exists,
power with the Bonferroni correction, group distribution, paraphrase check, reversal pairs.
Uses the engine's own split and grouping (no second implementation). Writes audit/out/round2.json.

Run: python3 audit/audit_round2.py
"""
import collections, itertools, json, math, os, re, sys, tomllib
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "engine"))
import core, run
from bench_curl import CurlTriage

Z = {0.975: 1.959964, 0.995: 2.575829, 0.8: 0.841621, 0.9: 1.281552}


def confusion(truth, pred, pos="real"):
    tp = sum(t == pos and p == pos for t, p in zip(truth, pred)); fn = sum(t == pos and p != pos for t, p in zip(truth, pred))
    fp = sum(t != pos and p == pos for t, p in zip(truth, pred)); tn = len(truth) - tp - fn - fp
    rec = tp / (tp + fn) if tp + fn else None; spec = tn / (tn + fp) if tn + fp else None
    return dict(n=len(truth), tp=tp, fn=fn, fp=fp, tn=tn, accuracy=round((tp + tn) / len(truth), 3) if truth else None,
                precision=round(tp / (tp + fp), 3) if tp + fp else None, recall=round(rec, 3) if rec is not None else None,
                specificity=round(spec, 3) if spec is not None else None,
                balanced_accuracy=round((rec + spec) / 2, 3) if rec is not None and spec is not None else None)


def majority_rule(train, key):
    by = collections.defaultdict(collections.Counter)
    for i in train:
        by[i[key]][i["label"]] += 1
    overall = collections.Counter(i["label"] for i in train).most_common(1)[0][0]
    return lambda v: by[v].most_common(1)[0][0] if v in by else overall


def per_year(items, preds):
    out = {}
    for y in sorted({i["year"] for i in items}):
        sub = [(i["label"], p) for i, p in zip(items, preds) if i["year"] == y]
        out[y] = confusion([a for a, _ in sub], [b for _, b in sub])
    return out


def main():
    cfg = tomllib.load(open(os.path.join(ROOT, "config.example.toml"), "rb"))
    bench = CurlTriage(os.path.join(ROOT, "..", "verify-layer", "data"))
    items = bench.items()
    dev, hold = run.splits(cfg, bench)
    import bench_curl
    groups, reasons = core.find_groups(items, cfg["rules"]["jaccard_min"], bench_curl.MANUAL_LINKS)
    gsize = {i: len(g) for g in groups for i in g}
    res = {}

    # ---------------- 1. author shift
    rep_n = collections.Counter(i["reporter"] for i in items)
    res["author"] = dict(
        reporters=len(rep_n),
        real_from_authors_with_more_than_3=sum(1 for i in items if i["label"] == "real" and rep_n[i["reporter"]] > 3),
        slop_from_authors_with_more_than_3=sum(1 for i in items if i["label"] == "slop" and rep_n[i["reporter"]] > 3),
        holdout_authors_seen_in_dev=len({i["reporter"] for i in hold} & {i["reporter"] for i in dev}),
        holdout_max_reports_per_author=max(collections.Counter(i["reporter"] for i in hold).values()),
        reporter_name_in_text_after_masking=sum(1 for i in items if i["reporter"] and i["reporter"].lower() in i["text"].lower()))
    f = majority_rule(dev, "reporter")
    res["author_baseline_dev_to_holdout"] = confusion([i["label"] for i in hold], [f(i["reporter"]) for i in hold])
    loo = [majority_rule([j for j in items if j["id"] != i["id"]], "reporter")(i["reporter"]) for i in items]
    res["author_baseline_leave_one_out_all"] = confusion([i["label"] for i in items], loo)
    multi = [k for k, i in enumerate(items) if rep_n[i["reporter"]] > 1]
    res["author_baseline_loo_only_repeat_authors"] = confusion([items[k]["label"] for k in multi], [loo[k] for k in multi])
    fy = majority_rule(dev, "year")
    res["year_baseline_dev_to_holdout"] = confusion([i["label"] for i in hold], [fy(i["year"]) for i in hold])
    res["majority_class_holdout"] = confusion([i["label"] for i in hold], ["real"] * len(hold))

    # ---------------- 4. per-year metrics for every baseline that exists
    scores = {s["id"]: s["score"] for s in json.load(open(os.path.join(ROOT, "..", "verify-layer", "results", "scores.json")))}
    loo_year = [majority_rule([j for j in items if j["id"] != i["id"]], "year")(i["year"]) for i in items]
    grounding_pred = ["slop" if scores[i["id"]] >= 4 else "real" for i in items]
    auc = {}
    for y in sorted({i["year"] for i in items}):
        p = [scores[i["id"]] for i in items if i["year"] == y and i["label"] == "slop"]
        n = [scores[i["id"]] for i in items if i["year"] == y and i["label"] == "real"]
        auc[y] = dict(n_slop=len(p), n_real=len(n),
                      auc=round(sum((a > b) + 0.5 * (a == b) for a in p for b in n) / (len(p) * len(n)), 3) if p and n else None)
    res["per_year"] = dict(
        year_baseline_leave_one_out=per_year(items, loo_year),
        grounding_v0_threshold4=per_year(items, grounding_pred),
        grounding_v0_auc=auc,
        grounding_v0_definition=("score = missing code identifiers + missing file paths + 2 x broken GitHub permalinks, "
                                 "checked against curl source at the report date (verify-layer experiment 1); no fitting, "
                                 "computed on all 152; AUC = P(score of a slop report > score of a real report), ties 1/2; "
                                 "threshold rule predicts slop when score >= 4"),
        model_conditions="UNKNOWN: no model has been run (none, checklist, tool)")

    # ---------------- 3. power with Bonferroni
    def n_ni(alpha_one_sided_q, power_q, psi, margin=0.05):
        return math.ceil((Z[alpha_one_sided_q] + Z[power_q]) ** 2 * psi / margin ** 2)
    res["power"] = dict(
        formula="n = (z_(1-a) + z_(1-b))^2 * psi / delta^2; paired difference of proportions, normal approximation, "
                "true difference 0; psi = share of real reports on which the two conditions disagree; delta = 0.05",
        one_sided_alpha_0_025_power_80={f"psi={p}": n_ni(0.975, 0.8, p) for p in (0.05, 0.1, 0.2)},
        bonferroni_5_one_sided_alpha_0_005_power_80={f"psi={p}": n_ni(0.995, 0.8, p) for p in (0.05, 0.1, 0.2)},
        bonferroni_5_one_sided_alpha_0_005_power_90={f"psi={p}": n_ni(0.995, 0.9, p) for p in (0.05, 0.1, 0.2)},
        superiority_per_test_alpha=cfg["rules"]["alpha_family"] / cfg["rules"]["holdout_budget"],
        superiority_min_b_given_c={c: next(b for b in range(c + 1, 60) if core.mcnemar_exact(b, c) < 0.01) for c in range(0, 5)},
        cp_bounds_zero_events_31=dict(one_sided_95=round(core.cp_upper(0, 31, 0.95), 4),
                                      one_sided_97_5_equals_two_sided_95_upper=round(core.cp_upper(0, 31, 0.975), 4)))

    # ---------------- 5. groups, paraphrase check, reversals
    side = {i["id"]: "DEV" for i in dev} | {i["id"]: "HOLDOUT" for i in hold}
    lab = {i["id"]: i["label"] for i in items}
    res["groups"] = [dict(size=len(g), side=sorted({side[x] for x in g}), labels=dict(collections.Counter(lab[x] for x in g)),
                          reporter=items[[i["id"] for i in items].index(g[0])]["reporter"], ids=g)
                     for g in sorted(groups, key=len, reverse=True)]
    res["group_reasons_non_author"] = [dict(pair=list(k), why=v) for k, v in reasons.items()]
    S1 = {i["id"]: set(re.findall(r"[a-z_][a-z0-9_]{2,}", i["text"].lower())) for i in items}
    top = sorted(((len(S1[a] & S1[b]) / len(S1[a] | S1[b]), a, b) for a, b in itertools.combinations(S1, 2)
                  if S1[a] and S1[b]), reverse=True)[:10]
    res["paraphrase_check_word_set_jaccard_top10"] = [dict(j=round(j, 3), a=a, b=b, labels=[lab[a], lab[b]],
                                                           same_group=gsize.get(a) is not None and any(a in g and b in g for g in groups),
                                                           sides=[side[a], side[b]]) for j, a, b in top]
    cat = core.load_catalog()
    comps = {tuple(t["components"]): n for n, t in cat["tools"].items() if t["kind"] == "composite"}
    res["reversal_pairs_kept_as_new_candidates"] = [
        dict(candidate=" -> ".join(c), reverses=comps[tuple(c[::-1])]) for c in core.candidates(cat, 2)
        if core.classify_chain(cat, c)[1] == "reversal of an existing composite"]

    json.dump(res, open(os.path.join(ROOT, "audit", "out", "round2.json"), "w"), indent=1)
    return res


if __name__ == "__main__":
    r = main()
    print(json.dumps(r, indent=1)[:9000])
