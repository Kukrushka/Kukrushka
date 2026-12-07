#!/usr/bin/env python3
"""Проверка на артефакт: разметка понятий OpenAlex у работ 2025–2026 «раздулась» неравномерно.
Пересчёт свежего прогноза айсберга (2025–2026) с поправкой на рост разметки каждого понятия."""
import os, sys
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import jload, span, auc, hyper_p
import iceberg as I

out = []
def say(s=""): print(s, flush=True); out.append(s)
Y = jload(I.P("drift_2022_2026.json")); f = jload(I.P("forecast.json")); rec = jload(I.P("recent.json.gz"))
rows, fn, d = I.table(2010, 2024); keep = {f"{a}|{b}" for a, b in f["дыры"]}
rows = [r for r in rows if f"{r['a']}|{r['b']}" in keep]
g = lambda c: ((Y[c].get("2025", 0) + Y[c].get("2026", 0)) / 2) / max(1, (Y[c].get("2022", 0) + Y[c].get("2023", 0) + Y[c].get("2024", 0)) / 3)
for r in rows:
    r["new"] = span(rec[f"{r['a']}|{r['b']}"], 2025, 2026); r["drift"] = g(r["a"]) * g(r["b"])
y = np.array([r["new"] >= 3 for r in rows], int)
S = {"Hole": np.array([r["hole"] for r in rows]), "популярность": np.array([r["pop"] for r in rows], float),
     "только рост разметки": np.array([r["drift"] for r in rows]), "популярность × рост разметки": np.array([r["pop"] * r["drift"] for r in rows])}
say("# Проверка на артефакт разметки OpenAlex (2025–2026)\n")
say(f"Медиана роста разметки понятий 2025–26 к 2022–24: {np.median([g(c) for c in Y]):.2f}×; по этажам: "
    + ", ".join(f"{fn[k][2:]} {np.median([g(c) for c in Y if I.concepts()[0][c] == k]):.1f}×" for k in range(8)) + "\n")
say("| чем угадывали мосты 2025–2026 | AUC |\n|---|---|")
for k, s in S.items(): say(f"| {k} | {auc(s, y):.3f} |")
# Hole против сильной базовой линии внутри групп по росту разметки
q = np.quantile(S["только рост разметки"], [0.25, 0.5, 0.75]); grp = np.digitize(S["только рост разметки"], q)
say("\nHole внутри групп с одинаковым ростом разметки (честное сравнение):\n\n| группа роста | дыр | мостов | AUC Hole | AUC популярности |\n|---|---|---|---|---|")
for k in range(4):
    m = grp == k
    if 0 < y[m].sum() < m.sum(): say(f"| {k + 1} | {m.sum()} | {y[m].sum()} | {auc(S['Hole'][m], y[m]):.3f} | {auc(S['популярность'][m], y[m]):.3f} |")
# кольцо без «раздутых» понятий
clean = [i for i, r in enumerate(rows) if g(r["a"]) <= 2 and g(r["b"]) <= 2]
say(f"\nБез понятий, разметка которых выросла больше чем в 2 раза: дыр {len(clean)}\n\n| разница этажей | дыр | мостов | доля |\n|---|---|---|---|")
for gap in range(1, 8):
    m = [i for i in clean if rows[i]["gap"] == gap]
    if m: say(f"| {gap} | {len(m)} | {int(y[m].sum())} | {100 * y[m].mean():.2f}% |")
ring = [i for i in clean if {rows[i]["fa"], rows[i]["fb"]} & {0, 1} and 7 in {rows[i]["fa"], rows[i]["fb"]}]
say(f"\nКольцо квант/атомы ↔ космос без раздутых понятий: дыр {len(ring)}, мостов {int(y[ring].sum())} ({100 * y[ring].mean():.2f}%)")
yc = y[clean]; sc = S["Hole"][clean]; pc = S["популярность"][clean]; M, N = int(yc.sum()), len(clean); K = N // 10
hit = int(yc[np.argsort(-sc, kind="stable")[:K]].sum())
say(f"Hole на чистых дырах: AUC {auc(sc, yc):.3f} (популярность {auc(pc, yc):.3f}); топ-10%: {hit}/{K} = {hit / K / (M / N):.1f}× случая, p = {hyper_p(hit, K, M, N):.2g}")
with open(os.path.join(I.R, "drift_check.md"), "w") as fh: fh.write("\n".join(out) + "\n")
