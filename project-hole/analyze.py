"""Шаг 4: прогноз только по прошлому (до 2015) -> печать -> раскрытие будущего (2017-2024) -> проверка гипотез H1-H3."""
import json, math, hashlib, itertools, sys
import numpy as np
N = sys.argv[1] if len(sys.argv) > 1 else "300"
pre = json.load(open(f"data/prereg_{N}.json")) if N != "80" else json.load(open("data/pilot80/prereg.json"))
raw = json.load(open(f"data/pairs_{N}.json")) if N != "80" else json.load(open("data/pilot80/pairs.json"))
names = {l.split(" ", 1)[0]: l.split(" ", 1)[1] for l in pre["понятия"]}
V = list(names); pairs = list(itertools.combinations(V, 2))
out = []
def say(s=""): print(s); out.append(s)
def span(d, a, b): return sum(c for y, c in d.items() if a <= int(y) <= b)

# ---------- ШАГ 1. Только прошлое ----------
old = {p: span(raw["|".join(p)], 2000, 2014) for p in pairs}
works_old = {c: span(raw[c], 2000, 2014) for c in V}
nbr = {c: set() for c in V}
for (a, b), n in old.items():
    if n >= 5: nbr[a].add(b); nbr[b].add(a)
holes = [p for p in pairs if old[p] <= 2]
def aa(a, b): return sum(1 / math.log(len(nbr[w])) for w in nbr[a] & nbr[b] if len(nbr[w]) > 1)
def jac(a, b): u = nbr[a] | nbr[b]; return len(nbr[a] & nbr[b]) / len(u) if u else 0
def pop(a, b): return math.log1p(works_old[a]) + math.log1p(works_old[b])
def ranks(s):
    s = np.asarray(s, float); _, inv, cnt = np.unique(s, return_inverse=True, return_counts=True)
    start = np.cumsum(cnt) - cnt; return (start + (cnt + 1) / 2)[inv]
S = {"Hole: дыры Свонсона (Адамик-Адар)": np.array([aa(*p) for p in holes]),
     "общие соседи": np.array([len(nbr[a] & nbr[b]) for a, b in holes], float),
     "Жаккар": np.array([jac(*p) for p in holes]),
     "популярность (соперник)": np.array([pop(*p) for p in holes]),
     "случайный выбор": np.random.default_rng(0).random(len(holes))}
S["смесь Hole + популярность"] = ranks(S["Hole: дыры Свонсона (Адамик-Адар)"]) + ranks(S["популярность (соперник)"])
K = max(1, len(holes) // 10)
top = lambda s: np.argsort(-s, kind="stable")[:K]
sealed = [holes[i] for i in top(S["Hole: дыры Свонсона (Адамик-Адар)"])]
say(f"Понятий: {len(V)}; пар: {len(pairs)}; дыр до 2015 (≤2 совместных статей): {len(holes)}; топ-10% = {K}")
say(f"Печать предрегистрации: {hashlib.sha256(json.dumps(pre, ensure_ascii=False, sort_keys=True, indent=1).encode()).hexdigest()}")
say(f"ПЕЧАТЬ прогноза Hole (до раскрытия будущего): {hashlib.sha256(json.dumps(sealed).encode()).hexdigest()}")

# ---------- ШАГ 2. Раскрываем будущее ----------
fut = np.array([span(raw["|".join(p)], 2017, 2024) >= 10 for p in holes], float)
M = int(fut.sum()); base = fut.mean()
say(f"\nДыр, ставших темой (≥10 совместных статей в 2017–2024): {M} из {len(holes)} = {base:.2%}\n")
def auc(s, y):
    r = ranks(s); n1 = y.sum(); n0 = len(y) - n1
    return (r[y == 1].sum() - n1 * (n1 + 1) / 2) / (n1 * n0)
def hyper_logp(k, K, M, N):
    lc = lambda n, r: math.lgamma(n + 1) - math.lgamma(r + 1) - math.lgamma(n - r + 1)
    terms = [lc(M, i) + lc(N - M, K - i) - lc(N, K) for i in range(k, min(K, M) + 1)]
    m = max(terms); return m + math.log(sum(math.exp(t - m) for t in terms))
say(f"| метод | точность топ-10% | лучше случая | AUC | p-value против случая |\n|---|---|---|---|---|")
for nm, s in S.items():
    i = top(s); k = int(fut[i].sum())
    say(f"| {nm} | {fut[i].mean():.1%} ({k}/{K}) | {fut[i].mean()/base:.2f}× | {auc(s, fut):.3f} | {math.exp(hyper_logp(k, K, M, len(holes))):.1e} |")

r = np.random.default_rng(1); d2, d3 = [], []
h, p_, m_ = S["Hole: дыры Свонсона (Адамик-Адар)"], S["популярность (соперник)"], S["смесь Hole + популярность"]
for _ in range(1000):
    i = r.integers(0, len(holes), len(holes)); y = fut[i]
    ap = auc(p_[i], y); d2.append(auc(h[i], y) - ap); d3.append(auc(m_[i], y) - ap)
def verdict(name, d, point):
    lo, hi = np.percentile(d, [2.5, 97.5]); ok = lo > 0
    say(f"{name}: {point:+.3f} (95% интервал {lo:+.3f} … {hi:+.3f}) → {'ПОДТВЕРЖДЕНО' if ok else 'НЕ ПОДТВЕРЖДЕНО'}")
i1 = top(h); k1 = int(fut[i1].sum())
say(f"\nH1 Hole лучше случая: p = {math.exp(hyper_logp(k1, K, M, len(holes))):.1e} → {'ПОДТВЕРЖДЕНО' if math.exp(hyper_logp(k1, K, M, len(holes))) < 0.01 else 'НЕ ПОДТВЕРЖДЕНО'}")
verdict("H2 Hole лучше популярности (разница AUC)", d2, auc(h, fut) - auc(p_, fut))
verdict("H3 Смесь лучше популярности (разница AUC)", d3, auc(m_, fut) - auc(p_, fut))

say("\nПримеры сбывшихся предсказаний Hole из топ-10% (было до 2015 → стало в 2017–2024):")
hits = sorted([i for i in i1 if fut[i]], key=lambda i: -span(raw["|".join(holes[i])], 2017, 2024))
for i in hits[:20]:
    a, b = holes[i]; say(f"- {names[a]} + {names[b]}: {old[holes[i]]} → {span(raw[f'{a}|{b}'], 2017, 2024)} статей")
open(f"results/results_{N}.md", "w").write("\n".join(out) + "\n")
