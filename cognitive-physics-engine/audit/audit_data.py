"""Audit items 1, 2, 3, 5: dataset by year, year-only leakage baseline, near-duplicate and reporter
groups, group-aware split, statistical power. Writes audit/out/*.json|csv|md. Deterministic.

Run: python3 audit/audit_data.py
"""
import collections, csv, itertools, json, math, os, random, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, "..", "verify-layer", "data")
OUT = os.path.join(ROOT, "audit", "out")
SHINGLE_K, JACCARD_MIN = 5, 0.30
MAX_GROUP_IN_HOLDOUT = 3   # larger groups (prolific reporters) stay in DEV so the holdout is not one author


def load():
    L = json.load(open(os.path.join(DATA, "labels.json")))
    items = []
    for x in L:
        r = json.load(open(os.path.join(DATA, "reports", f"{x['id']}.json")))
        items.append(dict(id=x["id"], label=x["label"], cve=x.get("cve"), year=(r.get("submitted_at") or "")[:4] or "none",
                          reporter=(r.get("reporter") or {}).get("username") or "unknown",
                          original_report_id=r.get("original_report_id"),
                          text=r.get("vulnerability_information") or ""))
    return items


def shingles(t):
    w = re.findall(r"\w+", t.lower())
    return {" ".join(w[i:i + SHINGLE_K]) for i in range(len(w) - SHINGLE_K + 1)}


# ------------------------------------------------------------------ 1. year table
def year_table(items, parts):
    rows = []
    for y in sorted({i["year"] for i in items}):
        row = dict(year=y)
        for pname, p in parts.items():
            sub = [i for i in p if i["year"] == y]
            row[f"{pname}_real"] = sum(i["label"] == "real" for i in sub)
            row[f"{pname}_slop"] = sum(i["label"] == "slop" for i in sub)
        rows.append(row)
    tot = dict(year="TOTAL")
    for k in rows[0]:
        if k != "year":
            tot[k] = sum(r[k] for r in rows)
    return rows + [tot]


# ------------------------------------------------------------------ 2. year-only baseline
def metrics(truth, pred, pos="real"):
    tp = sum(t == pos and p == pos for t, p in zip(truth, pred))
    tn = sum(t != pos and p != pos for t, p in zip(truth, pred))
    fp = sum(t != pos and p == pos for t, p in zip(truth, pred))
    fn = sum(t == pos and p != pos for t, p in zip(truth, pred))
    rec = tp / (tp + fn) if tp + fn else float("nan")
    spec = tn / (tn + fp) if tn + fp else float("nan")
    return dict(n=len(truth), accuracy=(tp + tn) / len(truth), precision=tp / (tp + fp) if tp + fp else float("nan"),
                recall=rec, specificity=spec, balanced_accuracy=(rec + spec) / 2,
                confusion=dict(tp=tp, fn=fn, fp=fp, tn=tn))


def year_rule(train):
    by = collections.defaultdict(collections.Counter)
    for i in train:
        by[i["year"]][i["label"]] += 1
    overall = collections.Counter(i["label"] for i in train).most_common(1)[0][0]
    return lambda y: by[y].most_common(1)[0][0] if by.get(y) else overall


def auc(pos, neg):
    if not pos or not neg:
        return float("nan")
    return sum((p > n) + 0.5 * (p == n) for p in pos for n in neg) / (len(pos) * len(neg))


# ------------------------------------------------------------------ 3. groups
class UF:
    def __init__(self, ids): self.p = {i: i for i in ids}
    def find(self, a):
        while self.p[a] != a:
            self.p[a] = self.p[self.p[a]]; a = self.p[a]
        return a
    def union(self, a, b): self.p[self.find(a)] = self.find(b)


def groups(items):
    ids = [i["id"] for i in items]
    S = {i["id"]: shingles(i["text"]) for i in items}
    uf, reasons, sims = UF(ids), collections.defaultdict(list), []
    for a, b in itertools.combinations(ids, 2):
        if S[a] and S[b]:
            j = len(S[a] & S[b]) / len(S[a] | S[b])
            sims.append(j)
            if j >= JACCARD_MIN:
                uf.union(a, b); reasons[(a, b)].append(f"text Jaccard {j:.2f} on {SHINGLE_K}-word shingles")
    byid = {i["id"]: i for i in items}
    for i in items:
        o = str(i["original_report_id"]) if i["original_report_id"] else None
        if o and o in byid:
            uf.union(i["id"], o); reasons[(i["id"], o)].append("HackerOne original_report_id")
    rep = collections.defaultdict(list)
    for i in items:
        rep[i["reporter"]].append(i["id"])
    for r, members in rep.items():
        for a in members[1:]:
            uf.union(members[0], a)
        if len(members) > 1:
            reasons[(r,)].append(f"same reporter '{r}' ({len(members)} reports)")
    comp = collections.defaultdict(list)
    for i in ids:
        comp[uf.find(i)].append(i)
    gl = [sorted(m) for m in comp.values() if len(m) > 1]
    hist = collections.Counter(min(9, int(s * 10)) for s in sims)
    return gl, reasons, hist


def group_split(items, grp, frac, seed):
    """Whole groups go to one side; balance labels by greedy assignment in a seeded random order."""
    gid = {i: min(g) for g in grp for i in g}
    units = collections.defaultdict(list)
    for it in items:
        units[gid.get(it["id"], it["id"])].append(it)
    keys = sorted(units); random.Random(seed).shuffle(keys)
    keys.sort(key=lambda k: -len(units[k]))         # big groups first, order inside a size seeded
    tot = collections.Counter(i["label"] for i in items)
    target = {l: frac * n for l, n in tot.items()}
    hold = collections.Counter(); H, D = [], []
    for k in keys:
        c = collections.Counter(i["label"] for i in units[k])
        fits = len(units[k]) <= MAX_GROUP_IN_HOLDOUT and all(hold[l] + c[l] <= target[l] + 0.5 for l in c)
        if fits and sum(hold.values()) < frac * len(items):
            H += units[k]; hold.update(c)
        else:
            D += units[k]
    return D, H


# ------------------------------------------------------------------ 5. power
def cp_upper(x, n, conf=0.975):
    """One-sided Clopper-Pearson upper bound."""
    if x >= n:
        return 1.0
    lo, hi = x / n, 1.0
    for _ in range(80):
        mid = (lo + hi) / 2
        tail = sum(math.comb(n, k) * mid ** k * (1 - mid) ** (n - k) for k in range(x + 1))
        lo, hi = (mid, hi) if tail > 1 - conf else (lo, mid)
    return hi


def n_noninferiority(margin, psi, z_a=1.959964, z_b=0.841621):
    """Paired difference of proportions (McNemar-based normal approximation), true difference 0:
    n = (z_a + z_b)^2 * psi / margin^2, psi = probability a positive case is discordant."""
    return math.ceil((z_a + z_b) ** 2 * psi / margin ** 2)


def main():
    os.makedirs(OUT, exist_ok=True)
    items = load()
    sys.path.insert(0, os.path.join(ROOT, "engine"))
    import core, tomllib
    rules = tomllib.load(open(os.path.join(ROOT, "config.example.toml"), "rb"))["rules"]
    old_dev, old_hold = core.split([dict(i) for i in items], rules["holdout_frac"], rules["split_seed"],
                                   [("3150884", "3153497")])
    grp, reasons, hist = groups(items)
    # the split itself comes from the engine (single implementation, includes manual links and fix commits)
    import run
    from bench_curl import CurlTriage
    cfg = tomllib.load(open(os.path.join(ROOT, "config.example.toml"), "rb"))
    edev, ehold = run.splits(cfg, CurlTriage(DATA))
    ids_dev, ids_hold = {i["id"] for i in edev}, {i["id"] for i in ehold}
    dev = [i for i in items if i["id"] in ids_dev]; hold = [i for i in items if i["id"] in ids_hold]
    res = {}

    # 1
    res["year_table"] = year_table(items, dict(all=items, old_dev=old_dev, old_hold=old_hold, dev=dev, hold=hold))
    # 2
    f = year_rule(dev)
    res["year_only_dev_to_holdout"] = metrics([i["label"] for i in hold], [f(i["year"]) for i in hold])
    res["year_only_dev_resubstitution"] = metrics([i["label"] for i in dev], [f(i["year"]) for i in dev])
    loo = [year_rule([j for j in items if j["id"] != i["id"]])(i["year"]) for i in items]
    res["year_only_leave_one_out_all"] = metrics([i["label"] for i in items], loo)
    scores = {s["id"]: s["score"] for s in json.load(open(os.path.join(ROOT, "..", "verify-layer", "results", "scores.json")))}
    per_year = {}
    for y in sorted({i["year"] for i in items}):
        p = [scores[i["id"]] for i in items if i["year"] == y and i["label"] == "slop"]
        n = [scores[i["id"]] for i in items if i["year"] == y and i["label"] == "real"]
        per_year[y] = dict(slop=len(p), real=len(n), grounding_auc=auc(p, n))
    res["grounding_v0_auc_by_year"] = per_year
    # 3
    res["duplicate_criterion"] = dict(shingles=f"{SHINGLE_K}-word, lowercased \\w+ tokens", jaccard_min=JACCARD_MIN,
                                      also="same HackerOne original_report_id; same reporter")
    res["jaccard_histogram_deciles"] = {f"{k/10:.1f}-{(k+1)/10:.1f}": v for k, v in sorted(hist.items())}
    lab = {i["id"]: i["label"] for i in items}
    res["groups"] = [dict(ids=g, labels=dict(collections.Counter(lab[x] for x in g))) for g in sorted(grp, key=len, reverse=True)]
    res["group_reasons"] = [dict(key=list(k), reasons=v) for k, v in reasons.items()]
    res["split"] = dict(dev=len(dev), hold=len(hold),
                        dev_labels=dict(collections.Counter(i["label"] for i in dev)),
                        hold_labels=dict(collections.Counter(i["label"] for i in hold)),
                        hold_ids=sorted(i["id"] for i in hold))
    # 5
    n_pos_hold = sum(i["label"] == "real" for i in hold)
    res["power"] = dict(
        n_real_holdout=n_pos_hold,
        best_case_upper_bound_miss_increase=cp_upper(0, n_pos_hold),
        note="best case = zero real reports newly missed; bound is one-sided 97.5% Clopper-Pearson on the "
             "share of real reports the tool newly misses (conservative: ignores newly caught ones)",
        n_needed_margin_5pp={f"psi={psi}": n_noninferiority(0.05, psi) for psi in (0.05, 0.10, 0.20)},
        achievable_margin_with_this_n={f"psi={psi}": round((1.959964 + 0.841621) * math.sqrt(psi / n_pos_hold), 3)
                                       for psi in (0.05, 0.10, 0.20)})
    json.dump(res, open(os.path.join(OUT, "data_audit.json"), "w"), indent=1)
    with open(os.path.join(OUT, "split_holdout_ids.txt"), "w") as fh:
        fh.write("\n".join(res["split"]["hold_ids"]) + "\n")
    with open(os.path.join(OUT, "groups.csv"), "w", newline="") as fh:
        w = csv.writer(fh); w.writerow(["group", "id", "label", "reporter", "year"])
        byid = {i["id"]: i for i in items}
        for n, g in enumerate(res["groups"]):
            for x in g["ids"]:
                w.writerow([n, x, byid[x]["label"], byid[x]["reporter"], byid[x]["year"]])
    return res


if __name__ == "__main__":
    r = main()
    print(json.dumps({k: v for k, v in r.items() if k not in ("group_reasons", "split")}, indent=1)[:6000])
    print("split", {k: v for k, v in r["split"].items() if k != "hold_ids"})
