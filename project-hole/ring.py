#!/usr/bin/env python3
"""Кольцо айсберга: мосты «квантовый мир / атомы ↔ космос».

  python3 ring.py     как Hole сработал на кольце в 2025–2026, и запечатанный список пустых мостов на 2027–2028
Данные — уже скачанные для iceberg.py (пары 2000–2024, 2025–2026 для дыр прогноза).
"""
import os, sys
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import jload, jsave, sha, span, auc, hyper_p
import iceberg as I

out = []
def say(s=""): print(s, flush=True); out.append(s)
SMALL, BIG = {0, 1}, {7}   # этажи 1-2 (квант, атомы) и 8 (космос)
PHYS = SMALL | BIG          # «физический» Hole: общие соседи только с этих этажей


def main():
    f = jload(I.P("forecast.json")); rec = jload(I.P("recent.json.gz"))
    rows, fn, d = I.table(2010, 2024); keep = {f"{a}|{b}" for a, b in f["дыры"]}
    fl, names, _ = I.concepts(); C = sorted(fl)
    # соседи в графе 2010-2024 — чтобы показать, ЧЕРЕЗ что идёт мост
    adj = {c: set() for c in C}
    for i, a in enumerate(C):
        for b in C[i + 1:]:
            if span(d[f"{a}|{b}"], 2010, 2024) >= I.EDGE: adj[a].add(b); adj[b].add(a)
    ring = [r for r in rows if f"{r['a']}|{r['b']}" in keep and ({r["fa"], r["fb"]} & SMALL) and ({r["fa"], r["fb"]} & BIG)]
    for r in ring:
        y = rec[f"{r['a']}|{r['b']}"]; r["new"] = span(y, 2025, 2026)
        common = adj[r["a"]] & adj[r["b"]]
        r["phys"] = sum(1 / np.log(len(adj[z])) for z in common if fl[z] in PHYS and len(adj[z]) > 1)
        r["via"] = sorted([z for z in common if fl[z] in PHYS], key=lambda z: len(adj[z]))[:3]
    y = np.array([r["new"] >= 3 for r in ring], int); s = np.array([r["hole"] for r in ring]); p = np.array([r["pop"] for r in ring], float)
    M, N = int(y.sum()), len(ring); K = max(1, N // 10); top = np.argsort(-s, kind="stable")[:K]; hit = int(y[top].sum())
    say("# Кольцо айсберга: квантовый мир и атомы ↔ космос\n")
    say(f"Печать правил айсберга: {f['печать_правил']}; печать прогноза 2025–2026: {sha(f)}\n")
    say(f"Пустых мостов на кольце (≤ 2 общих статей в 2010–2024): {N}; заполнились в 2025–2026 (≥ 3 статей): {M} ({100 * M / N:.1f}%)\n")
    say(f"Как сработал запечатанный прогноз на кольце: AUC Hole {auc(s, y):.3f}, популярность {auc(p, y):.3f}; "
        f"топ-10% по Hole: {hit}/{K} = {hit / K / (M / N):.1f}× случая, p = {hyper_p(hit, K, M, N):.2g}\n")
    ph = np.array([r["phys"] for r in ring]); tp = np.argsort(-ph, kind="stable")[:K]; hp = int(y[tp].sum())
    say(f"Разведка (придумано после того, как увидел исход — не проверка): «физический» Hole, только через соседей с этажей квант/атомы/космос: "
        f"AUC {auc(ph, y):.3f}, топ-10%: {hp}/{K} = {hp / K / (M / N):.1f}× случая\n")
    say("Мосты, которые появились в 2025–2026 (по числу статей):\n")
    for r in sorted([r for r in ring if r["new"] >= 3], key=lambda r: -r["new"]):
        say(f"- {r['na']} ↔ {r['nb']}: {r['new']} статей (через: {', '.join(names[z] for z in r['via']) or '—'})")
    # список на 2027–2028: пустые и в 2025–2026 (< 3 статей), по убыванию Hole
    nxt = sorted([r for r in ring if r["new"] < 3], key=lambda r: (-r["phys"], r["a"], r["b"]))[:30]
    plan = {"вопрос": "Какие мосты квант/атомы ↔ космос появятся в 2027–2028?",
            "отбор": "межэтажные дыры прогноза айсберга (≤ 2 общих статей 2010–2024) между этажами 1–2 и 8, у которых < 3 статей в 2025–2026; первые 30 по «физическому» Hole — Адамик-Адар только через общих соседей с этажей 1, 2, 8 (граф 2010–2024)",
            "событие": ">= 3 совместных статей за 2027–2028", "проверка": "в 2029 году: доля событий в списке против остальных пустых мостов кольца",
            "список": [{"a": r["a"], "b": r["b"], "пара": f"{r['na']} ↔ {r['nb']}", "hole": round(r["hole"], 3), "phys_hole": round(r["phys"], 3), "статей_2025_2026": r["new"]} for r in nxt],
            "остальные_пустые": [[r["a"], r["b"]] for r in ring if r["new"] < 3 and r not in nxt]}
    jsave(plan, I.P("ring_2027.json"))
    say(f"\n## Запечатанный список на 2027–2028 (печать {sha(plan)})\n")
    for i, r in enumerate(nxt, 1):
        say(f"{i}. {r['na']} ↔ {r['nb']} — через: {', '.join(names[z] for z in r['via']) or '—'} (статей в 2025–26: {r['new']})")
    with open(os.path.join(I.R, "ring.md"), "w") as fh: fh.write("\n".join(out) + "\n")


if __name__ == "__main__":
    main()
