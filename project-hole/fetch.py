"""Шаг 3: скачать по годам число совместных статей для каждого понятия и каждой пары (OpenAlex, без ключа)."""
import json, urllib.request, itertools, time, os, sys
from concurrent.futures import ThreadPoolExecutor
H = {"User-Agent": "hole-test/0.1"}
def get(u):
    for k in range(6):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u, headers=H), timeout=120))
        except Exception as e:
            err = e; time.sleep(1.5 * (k + 1))
    raise err
V = [l.split(" ", 1)[0] for l in json.load(open("data/prereg_" + sys.argv[1] + ".json"))["понятия"]]
out_f = "data/pairs_" + sys.argv[1] + ".json"
res = json.load(open(out_f)) if os.path.exists(out_f) else {}
def years(filt):
    d = get(f"https://api.openalex.org/works?filter={filt},publication_year:2000-2024&group_by=publication_year&per_page=200")
    return {g["key"]: g["count"] for g in d["group_by"]}
jobs = [(a,) for a in V] + list(itertools.combinations(V, 2))
jobs = [j for j in jobs if "|".join(j) not in res]
def work(j):
    return "|".join(j), years(",".join(f"concepts.id:{c}" for c in j))
t0 = time.time()
with ThreadPoolExecutor(8) as ex:
    for i, (k, y) in enumerate(ex.map(work, jobs)):
        res[k] = y
        if i % 5000 == 0:
            json.dump(res, open(out_f, "w")); print(i, len(jobs), f"{time.time()-t0:.0f}s", flush=True)
json.dump(res, open(out_f, "w")); print("готово", len(res), f"{time.time()-t0:.0f}s")
