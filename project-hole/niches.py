#!/usr/bin/env python3
"""Поиск ниш: подтверждённые растущие дыры (статьи 2025-2026) против числа проектов на GitHub.
Ниша = о теме уже пишут учёные, а готовых программ ещё мало.  Запуск: python3 niches.py"""
import json, os, re, subprocess, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import jload

def clean(n): return re.sub(r"\s*\(.*?\)", "", n).strip().lower()
def names(path):
    pre = jload(path)["понятия"]
    pre = pre if isinstance(pre, list) else [x for v in pre.values() for x in v]
    return {l.split(" ", 1)[0]: l.split(" ", 1)[1] for l in pre}
cands = []
for tag, rows_p, rec_p, pre_p in [("ИИ×другое", "data/cross/forecast_rows.json.gz", "data/cross/recent.json.gz", "data/cross/prereg.json"),
                                  ("ИИ", "data/ai/forecast_rows.json.gz", "data/ai/recent.json.gz", "data/ai/prereg.json")]:
    rows, rec, nm = jload(rows_p), jload(rec_p), names(pre_p)
    for r in rows[: len(rows) // 10]:                       # только топ-10% запечатанного прогноза Hole
        n = rec[r["a"] + "|" + r["b"]]
        if n >= 3: cands.append(dict(tag=tag, a=nm[r["a"]], b=nm[r["b"]], papers=n, old=r["old"]))
cands.sort(key=lambda c: -c["papers"]); cands = cands[:40]
def gh(q):
    for k in range(4):
        p = subprocess.run(["gh", "api", "-X", "GET", "search/repositories", "-f", f"q={q}", "-f", "per_page=1", "--jq", ".total_count"],
                           capture_output=True, text=True)
        if p.returncode == 0: return int(p.stdout.strip())
        time.sleep(20 * (k + 1))
    return None
for c in cands:
    q = f'"{clean(c["a"])}" "{clean(c["b"])}" in:name,description,readme'
    c["repos"] = gh(q); time.sleep(2.2)
    c["repos_2025"] = gh(q + " created:>=2025-01-01"); time.sleep(2.2)
    c["score"] = c["papers"] / (1 + (c["repos"] or 0))
cands.sort(key=lambda c: -c["score"])
json.dump(cands, open("results/niches.json", "w"), ensure_ascii=False, indent=1)
lines = ["# Кандидаты в ниши: растёт в науке, мало программ на GitHub\n",
         "| # | область | тема | статей 2025–26 | репозиториев всего | из них с 2025 | оценка ниши |", "|---|---|---|---|---|---|---|"]
for i, c in enumerate(cands, 1):
    lines.append(f"| {i} | {c['tag']} | {c['a']} + {c['b']} | {c['papers']} | {c['repos']} | {c['repos_2025']} | {c['score']:.1f} |")
open("results/niches.md", "w").write("\n".join(lines) + "\n"); print("\n".join(lines[:28]))
