"""Шаг 1: словарь медицинских понятий из OpenAlex (без ключа API)."""
import json, urllib.request
H = {"User-Agent": "hole-test/0.1"}
def get(u):
    for _ in range(4):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u, headers=H), timeout=90))
        except Exception as e: err = e
    raise err
def levels(ids):
    out = {}
    for i in range(0, len(ids), 50):
        d = get("https://api.openalex.org/concepts?per_page=50&select=id,display_name,level,works_count&filter=openalex:" + "|".join(ids[i:i+50]))
        for c in d["results"]: out[c["id"].split("/")[-1]] = (c["display_name"], int(c["level"]), int(c["works_count"]))
    return out
NONMED = {"Law","Political science","Philosophy","Economics","Business","Computer science","Engineering","Mathematics","Physics",
          "Materials science","Sociology","Linguistics","Art","History","Geography","Geology","Programming language","Operating system",
          "Management","Finance","Marketing","Accounting","Statistics","Economic growth","Machine learning","Artificial intelligence",
          "Psychotherapist","Developmental psychology","Social psychology","Social science","Pedagogy","Mathematics education","Medical education","Nursing"}
top = [x["key"].split("/")[-1] for x in json.load(open("data/medicine_top200.json"))["group_by"]]
lv = levels(top)
seeds = [i for i in top if lv.get(i, ("", 0, 0))[1] in (1, 2) and lv[i][0] not in NONMED]
cand = {}
for s in seeds:
    d = get(f"https://api.openalex.org/works?filter=concepts.id:{s},concepts.id:C71924100,publication_year:2000-2014&group_by=concepts.id&per_page=200")
    for x in d["group_by"]: cand[x["key"].split("/")[-1]] = 1
lv2 = levels(list(cand))
v = sorted([(i,) + lv2[i] for i in lv2 if lv2[i][1] >= 3], key=lambda t: -t[3])
json.dump(v, open("data/vocab.json", "w"), ensure_ascii=False)
print(len(seeds), "seeds;", len(v), "concepts level 3+")
