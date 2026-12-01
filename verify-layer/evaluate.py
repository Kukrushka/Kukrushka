"""Score reports from grounding features and measure how well the score separates slop from real."""
import json, re, sys
R = json.load(open("results/grounding.json"))

def codey(w):
    if re.fullmatch(r"[0-9a-f]{7,40}", w): return False            # git hashes
    if re.fullmatch(r"[A-Z][A-Z0-9_]+", w) and not re.match(r"CURL(OPT|E|INFO|M|SH|U|UE|PX|AUTH)_", w): return False  # env vars / headings
    return "_" in w or bool(re.search(r"[a-z][A-Z]", w))             # snake_case or camelCase

def score(r):
    miss_code = [w for w in r["missing_idents"] if codey(w)]
    miss_paths = r["path_n"] - r["path_ok"]
    bad_perm = r["perm_n"] - r["perm_ok"]
    return len(miss_code) + miss_paths + 2 * bad_perm, miss_code

rows = []
for r in R:
    s, mc = score(r)
    rows.append((s, r["label"], r["id"], r["title"], mc))

def auc(rows):
    pos = [s for s, l, *_ in rows if l == "slop"]; neg = [s for s, l, *_ in rows if l == "real"]
    w = sum((p > n) + 0.5 * (p == n) for p in pos for n in neg)
    return w / (len(pos) * len(neg))

print("AUC (slop scores higher):", round(auc(rows), 3))
print("thr | slop flagged | real flagged (false alarms)")
for t in range(1, 7):
    sf = sum(s >= t for s, l, *_ in rows if l == "slop"); rf = sum(s >= t for s, l, *_ in rows if l == "real")
    print(f" >={t} | {sf}/49 ({sf/49:.0%}) | {rf}/103 ({rf/103:.0%})")
json.dump([dict(score=s, label=l, id=i, title=t, missing_code=mc) for s, l, i, t, mc in rows],
          open("results/scores.json", "w"), indent=1)
if "-v" in sys.argv:
    for s, l, i, t, mc in sorted(rows, reverse=True)[:40]: print(s, l, i, (t or "")[:60], mc[:5])
