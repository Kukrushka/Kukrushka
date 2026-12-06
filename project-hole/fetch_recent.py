"""Шаг 6: скачать совместные статьи 2025-2026 для всех дыр из запечатанного прогноза."""
import json, urllib.request, time, os
from concurrent.futures import ThreadPoolExecutor
H = {"User-Agent": "hole-test/0.1"}
def get(u):
    for k in range(6):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u, headers=H), timeout=120))
        except Exception as e: err = e; time.sleep(1.5 * (k + 1))
    raise err
rows = json.load(__import__("gzip").open("data/forecast_rows.json.gz"))
def work(r):
    d = get(f"https://api.openalex.org/works?filter=concepts.id:{r['a']},concepts.id:{r['b']},publication_year:2025-2026&per_page=1&select=id")
    return r["a"] + "|" + r["b"], d["meta"]["count"]
with ThreadPoolExecutor(8) as ex: res = dict(ex.map(work, rows))
json.dump(res, __import__("gzip").open("data/recent_2025_2026.json.gz", "wt")); print("готово", len(res))
