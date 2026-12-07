#!/usr/bin/env python3
"""Дыра в разметке ≠ дыра в науке. Проверяем кандидатов поиском по названиям и аннотациям OpenAlex (2000–2026)."""
import os, re, sys, urllib.parse
from concurrent.futures import ThreadPoolExecutor
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import API, get, jload, jsave, span
import iceberg as I

out = []
def say(s=""): print(s, flush=True); out.append(s)
clean = lambda n: re.sub(r"\s*\(.*?\)", "", n).strip()
def count(terms):
    f = ",".join("title_and_abstract.search:" + urllib.parse.quote(f'"{clean(t)}"') for t in terms)
    return get(f"{API}/works?filter={f},publication_year:2000-2026&per_page=1")["meta"]["count"]

# (а) айсберг: чистые дыры (рост разметки <= 2x), всё ещё пустые в 2025–26, топ-60 по Hole
Y = jload(I.P("drift_2022_2026.json")); f = jload(I.P("forecast.json")); rec = jload(I.P("recent.json.gz"))
g = lambda c: ((Y[c].get("2025", 0) + Y[c].get("2026", 0)) / 2) / max(1, sum(Y[c].get(str(k), 0) for k in (2022, 2023, 2024)) / 3)
rows, fn, d = I.table(2010, 2024); keep = {f"{a}|{b}" for a, b in f["дыры"]}
ice = [r for r in rows if f"{r['a']}|{r['b']}" in keep and g(r["a"]) <= 2 and g(r["b"]) <= 2 and span(rec[f"{r['a']}|{r['b']}"], 2025, 2026) < 3]
ice = sorted(ice, key=lambda r: -r["hole"])[:60]
# (б) медицина: список треугольников на 2027–2028
med = jload(os.path.join(I.HERE, "data", "kdim", "next_medicine_forecast.json"))["список"]
jobs = [("айсберг", [r["na"], r["nb"]], f"{fn[r['fa']][2:]} ↔ {fn[r['fb']][2:]}") for r in ice] + [("медицина", r["names"], "треугольник") for r in med]
with ThreadPoolExecutor(6) as ex: cnt = list(ex.map(lambda j: count(j[1]), jobs))
res = [dict(src=s, terms=t, where=w, text=c) for (s, t, w), c in zip(jobs, cnt)]
jsave(res, I.P("textcheck.json"))
for src in ("айсберг", "медицина"):
    R = [r for r in res if r["src"] == src]; c = np.array([r["text"] for r in R])
    say(f"## {src}: {len(R)} кандидатов\n")
    say(f"Статей с этими словами вместе в названии/аннотации (2000–2026): медиана {np.median(c):.0f}; ноль у {int((c == 0).sum())}; ≤ 3 у {int((c <= 3).sum())}; ≥ 50 у {int((c >= 50).sum())}\n")
    say("Настоящие пустоты (≤ 3 статей по тексту):\n")
    for r in sorted([r for r in R if r["text"] <= 3], key=lambda r: r["text"]):
        say(f"- {' + '.join(clean(t) for t in r['terms'])} [{r['where']}]: {r['text']}")
    say("\nЛожные дыры (≥ 50 статей по тексту — тема есть, просто разметка её не видит):\n")
    for r in sorted([r for r in R if r["text"] >= 50], key=lambda r: -r["text"])[:8]:
        say(f"- {' + '.join(clean(t) for t in r['terms'])}: {r['text']}")
    say()
with open(os.path.join(I.R, "textcheck.md"), "w") as fh: fh.write("\n".join(out) + "\n")
