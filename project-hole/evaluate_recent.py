"""Шаг 7: раскрыть 2025-2026 и проверить запечатанный прогноз (гипотеза H4)."""
import json, hashlib, math
import numpy as np
plan_s = open("data/forecast_2025_2026.json").read()
rows = json.load(__import__("gzip").open("data/forecast_rows.json.gz")); rec = json.load(__import__("gzip").open("data/recent_2025_2026.json.gz"))
out = []
names = {l.split(" ", 1)[0]: l.split(" ", 1)[1] for l in json.load(open("data/prereg_300.json"))["понятия"]}
def say(s=""): print(s); out.append(s)
say(f"Печать прогноза: {hashlib.sha256(plan_s.encode()).hexdigest()}")
y = np.array([rec[r["a"] + "|" + r["b"]] >= 3 for r in rows], float)
def ranks(s):
    _, inv, cnt = np.unique(np.asarray(s, float), return_inverse=True, return_counts=True)
    return (np.cumsum(cnt) - cnt + (cnt + 1) / 2)[inv]
def auc(s, y): r = ranks(s); n1 = y.sum(); return (r[y == 1].sum() - n1 * (n1 + 1) / 2) / (n1 * (len(y) - n1))
def hyper_p(k, K, M, N):
    lc = lambda n, r: math.lgamma(n + 1) - math.lgamma(r + 1) - math.lgamma(n - r + 1)
    t = [lc(M, i) + lc(N - M, K - i) - lc(N, K) for i in range(k, min(K, M) + 1)]; m = max(t)
    return math.exp(m + math.log(sum(math.exp(x - m) for x in t)))
S = {"Hole": np.array([r["hole"] for r in rows]), "популярность": np.array([r["pop"] for r in rows]),
     "случайный выбор": np.random.default_rng(0).random(len(rows))}
K = len(rows) // 10; M = int(y.sum())
say(f"Дыр на 2024 год: {len(rows)}; уже начали закрываться в 2025–2026 (≥3 статей): {M} = {y.mean():.2%}")
say("| метод | точность топ-10% | лучше случая | AUC | p против случая |\n|---|---|---|---|---|")
for nm, s in S.items():
    i = np.argsort(-s, kind="stable")[:K]; k = int(y[i].sum())
    say(f"| {nm} | {y[i].mean():.1%} ({k}/{K}) | {y[i].mean()/y.mean():.2f}× | {auc(s, y):.3f} | {hyper_p(k, K, M, len(rows)):.1e} |")
r = np.random.default_rng(1); d = []
for _ in range(1000):
    i = r.integers(0, len(rows), len(rows)); d.append(auc(S["Hole"][i], y[i]) - auc(S["популярность"][i], y[i]))
lo, hi = np.percentile(d, [2.5, 97.5])
say(f"H4: Hole − популярность (AUC) = {auc(S['Hole'], y) - auc(S['популярность'], y):+.3f}, интервал {lo:+.3f} … {hi:+.3f} → {'ПОДТВЕРЖДЕНО' if lo > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")
top = rows[:K]
say("\nТоп-25 прогнозов Hole: уже начали сбываться (✅) или всё ещё открыты (🔓):")
for r in top[:25]:
    n = rec[r["a"] + "|" + r["b"]]
    say(f"- {'✅' if n >= 3 else '🔓'} {names[r['a']]} + {names[r['b']]} | 2010–24: {r['old']} | 2025–26: {n} | мосты: {', '.join(r['bridges'][:3])}")
open("results/forecast_2025_2026.md", "w").write("\n".join(out) + "\n")
