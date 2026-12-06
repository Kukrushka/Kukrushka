"""Шаг 5: свежий прогноз по ВСЕМ данным до 2024 -> печать -> проверка на 2025-2026 (которые ещё не скачаны)."""
import json, math, hashlib, itertools
import numpy as np
pre = json.load(open("data/prereg_300.json")); raw = json.load(open("data/pairs_300.json"))
names = {l.split(" ", 1)[0]: l.split(" ", 1)[1] for l in pre["понятия"]}
V = list(names); pairs = list(itertools.combinations(V, 2))
span = lambda d, a, b: sum(c for y, c in d.items() if a <= int(y) <= b)
old = {p: span(raw["|".join(p)], 2010, 2024) for p in pairs}
works = {c: span(raw[c], 2010, 2024) for c in V}
nbr = {c: set() for c in V}
for (a, b), n in old.items():
    if n >= 5: nbr[a].add(b); nbr[b].add(a)
holes = [p for p in pairs if old[p] <= 2]
aa = lambda a, b: sum(1 / math.log(len(nbr[w])) for w in nbr[a] & nbr[b] if len(nbr[w]) > 1)
rows = [dict(a=a, b=b, old=old[(a, b)], hole=aa(a, b), pop=math.log1p(works[a]) + math.log1p(works[b]),
             bridges=sorted(nbr[a] & nbr[b], key=lambda w: -min(old.get(tuple(sorted((a, w))), 0) if False else 0, 0))[:0] or
                     [names[w] for w in sorted(nbr[a] & nbr[b], key=lambda w: len(nbr[w]))[:5]]) for a, b in holes]
rows.sort(key=lambda r: -r["hole"])
plan = {
  "дата": "2026-12-06",
  "данные_для_прогноза": "2010-2024 (15 лет), ничего из 2025-2026 не скачано",
  "дыра": "<= 2 совместных статей за 2010-2024", "ребро": ">= 5 совместных статей за 2010-2024",
  "ранний_признак_открытия": ">= 3 совместных статей за 2025-2026",
  "H4": "Топ-10% Hole чаще получают ранний признак, чем случайные дыры (p<0.01) и чем топ-10% популярности (разница AUC, интервал > 0)",
  "прогноз_топ10": [r["a"] + "|" + r["b"] for r in rows[:max(1, len(rows) // 10)]],
}
s = json.dumps(plan, ensure_ascii=False, sort_keys=True, indent=1)
open("data/forecast_2025_2026.json", "w").write(s)
json.dump(rows, __import__("gzip").open("data/forecast_rows.json.gz", "wt"), ensure_ascii=False)
print("дыр на 2024 год:", len(holes), "| ПЕЧАТЬ ПРОГНОЗА:", hashlib.sha256(s.encode()).hexdigest())
