#!/usr/bin/env python3
"""Project Hole — поиск научных «дыр» с честной проверкой.

Одна программа для любой области из OpenAlex:
  python3 hole.py run --field materials --seed C192562407 --n 300

Шаги (каждый можно запустить отдельно):
  vocab     словарь понятий области
  prereg    правила и список понятий запечатываются ДО скачивания
  fetch     совместные статьи по годам 2000-2024 для каждой пары
  backtest  прогноз по 2000-2014 -> печать -> проверка на 2017-2024 (H1-H3)
  forecast  свежий прогноз по 2010-2024 -> печать (до скачивания 2025-2026)
  check     скачать 2025-2026 и проверить запечатанный прогноз (H4)
Нужны только Python 3 и numpy. Данные: https://openalex.org
"""
import argparse, gzip, hashlib, itertools, json, math, os, random, re, time, urllib.request
from concurrent.futures import ThreadPoolExecutor
import numpy as np

API = "https://api.openalex.org"
H = {"User-Agent": "hole-test/0.1"}
STOP = re.compile(r"\((military|chess|finance|politics|psychology|computer science|statistics|economics|linguistics|"
                  r"philosophy|music|journal|magazine|band|company|software|film|novel|album|mathematics|law|sociology|"
                  r"geology|botany|acoustics|topology|computer graphics|signal processing|electricity)\)", re.I)
GENERIC = {"Fabrication", "Characterization (materials science)", "Composite number", "Phase (matter)", "Analytical chemistry",
           "Calibration curve", "Linear range", "Throughput", "Process engineering", "Waste management", "Coincidence",
           "Scopus", "Project commissioning", "Mechanism of action", "Potency", "Rod", "Occult", "Gram", "Blot",
           # электротехника и шум разметки в области ИИ
           "AC power", "Inverter", "Power factor", "BitTorrent tracker", "Texture (cosmology)", "Microgrid", "Induction motor",
           "Converters", "Pulse-width modulation", "Harmonics", "Voltage droop", "Direct torque control", "Vector control",
           "Maximum power point tracking", "Electric power system", "Sørensen–Dice coefficient", "Search and rescue",
           "Pneumatic actuator", "Stuck-at fault", "Fault coverage", "Fault indicator", "Subpixel rendering", "Biorthogonal system",
           "Hopf bifurcation", "Bifurcation", "Synchronization of chaos", "Lyapunov exponent", "Robustness (evolution)", "Vagueness",
           "Workspace", "Haar", "Active suspension", "Settling time", "Noise measurement"}


# ---------------------------------------------------------------- утилиты
def get(url):
    err = None
    for k in range(6):
        try:
            return json.load(urllib.request.urlopen(urllib.request.Request(url, headers=H), timeout=120))
        except Exception as e:
            err = e; time.sleep(1.5 * (k + 1))
    raise err

def jload(path):
    return json.load(gzip.open(path, "rt") if path.endswith(".gz") else open(path))

def jsave(obj, path):
    with (gzip.open(path, "wt") if path.endswith(".gz") else open(path, "w")) as f:
        json.dump(obj, f, ensure_ascii=False, sort_keys=True, indent=None if path.endswith(".gz") else 1)

def sha(obj):
    return hashlib.sha256(json.dumps(obj, ensure_ascii=False, sort_keys=True).encode()).hexdigest()

def span(d, a, b):
    return sum(c for y, c in d.items() if a <= int(y) <= b)

def levels(ids):
    out = {}
    for i in range(0, len(ids), 50):
        d = get(f"{API}/concepts?per_page=50&select=id,display_name,level,works_count&filter=openalex:" + "|".join(ids[i:i + 50]))
        for c in d["results"]:
            out[c["id"].split("/")[-1]] = (c["display_name"], int(c["level"]), int(c["works_count"]))
    return out

def group(filt, years="2000-2014"):
    d = get(f"{API}/works?filter={filt},publication_year:{years}&group_by=concepts.id&per_page=200")
    return {g["key"].split("/")[-1]: g["count"] for g in d["group_by"]}

def ranks(s):
    _, inv, cnt = np.unique(np.asarray(s, float), return_inverse=True, return_counts=True)
    return (np.cumsum(cnt) - cnt + (cnt + 1) / 2)[inv]

def auc(s, y):
    r = ranks(s); n1 = y.sum()
    return (r[y == 1].sum() - n1 * (n1 + 1) / 2) / (n1 * (len(y) - n1))

def hyper_p(k, K, M, N):  # P(>= k попаданий в K, если выбирать наугад)
    lc = lambda n, r: math.lgamma(n + 1) - math.lgamma(r + 1) - math.lgamma(n - r + 1)
    t = [lc(M, i) + lc(N - M, K - i) - lc(N, K) for i in range(k, min(K, M) + 1)]
    m = max(t); return math.exp(m + math.log(sum(math.exp(x - m) for x in t)))


class Field:
    def __init__(self, a):
        self.a = a; self.dir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "data", a.field)
        self.res = os.path.join(os.path.dirname(os.path.abspath(__file__)), "results")
        os.makedirs(self.dir, exist_ok=True); os.makedirs(self.res, exist_ok=True)
        self.out = []

    p = lambda self, name: os.path.join(self.dir, name)

    def say(self, s=""):
        print(s, flush=True); self.out.append(s)

    # ------------------------------------------------------------ 1. словарь
    def vocab(self):
        seed = self.a.seed
        yrs = self.a.vocab_years
        top = group(f"concepts.id:{seed}", yrs)
        lv = levels(list(top))
        subs = [c for c in top if lv.get(c, ("", 0, 0))[1] in (1, 2) and top[c] / max(1, lv[c][2]) >= 0.25]
        field_count = dict(top)
        for s in subs:
            for c, n in group(f"concepts.id:{s},concepts.id:{seed}", yrs).items():
                field_count[c] = max(field_count.get(c, 0), n)
        forced = [c for c in (self.a.include or "").split(",") if c]
        lv.update(levels([c for c in set(field_count) | set(forced) if c not in lv]))
        voc = [(c, *lv[c], field_count[c]) for c in field_count if c in lv and lv[c][1] >= self.a.min_level
               and field_count[c] >= self.a.min_works and field_count[c] / max(1, lv[c][2]) >= 0.2
               and not STOP.search(lv[c][0]) and lv[c][0] not in GENERIC]
        voc.sort(key=lambda t: t[0])
        random.Random(self.a.rng).shuffle(voc)
        have = {t[0] for t in voc}
        voc = [(c, *lv[c], field_count.get(c, 0)) for c in forced if c in lv and c not in have] + voc  # заранее выбранные ключевые понятия  # порядок фиксируется зерном до любого взгляда на пары
        jsave(voc, self.p("vocab.json"))
        self.say(f"[vocab] подобластей: {len(subs)}; понятий в словаре: {len(voc)}")

    # ------------------------------------------------------------ 2. предрегистрация
    def prereg(self):
        voc = jload(self.p("vocab.json"))[: self.a.n]
        pre = {"область": self.a.field, "seed": self.a.seed, "дата": time.strftime("%Y-%m-%d"), "словарь": vars(self.a),
               "прошлое": "2000-2014", "разрыв": "2015-2016", "будущее": "2017-2024",
               "дыра": "<= 2 совместных статей в окне прошлого", "ребро": ">= 5 совместных статей в окне прошлого",
               "открытие": ">= 10 совместных статей за 2017-2024",
               "H1": "Hole (Адамик-Адар) в топ-10% дыр лучше случая, p < 0.01",
               "H2_главная": "AUC(Hole) - AUC(популярность) > 0, 95% бутстрэп-интервал выше 0",
               "H3": "смесь рангов Hole+популярность лучше популярности по AUC",
               "понятия": [f"{c} {n}" for c, n, *_ in voc]}
        jsave(pre, self.p("prereg.json"))
        self.say(f"[prereg] {len(voc)} понятий. ПЕЧАТЬ ПРЕДРЕГИСТРАЦИИ: {sha(pre)}")

    def concepts(self):
        return {l.split(" ", 1)[0]: l.split(" ", 1)[1] for l in jload(self.p("prereg.json"))["понятия"]}

    # ------------------------------------------------------------ 3. скачивание 2000-2024
    def fetch(self):
        V = list(self.concepts()); path = self.p("pairs.json.gz")
        res = jload(path) if os.path.exists(path) else {}
        jobs = [j for j in [(c,) for c in V] + list(itertools.combinations(V, 2)) if "|".join(j) not in res]
        def work(j):
            d = get(f"{API}/works?filter=" + ",".join(f"concepts.id:{c}" for c in j) +
                    ",publication_year:2000-2024&group_by=publication_year&per_page=200")
            return "|".join(j), {g["key"]: g["count"] for g in d["group_by"]}
        t0 = time.time()
        with ThreadPoolExecutor(8) as ex:
            for i, (k, y) in enumerate(ex.map(work, jobs)):
                res[k] = y
                if i % 5000 == 4999:
                    jsave(res, path); self.say(f"[fetch] {i + 1}/{len(jobs)} за {time.time() - t0:.0f} с")
        jsave(res, path); self.say(f"[fetch] готово: {len(res)} записей за {time.time() - t0:.0f} с")

    # ------------------------------------------------------------ общий граф и оценки
    def score(self, a0, a1):
        names = self.concepts(); V = list(names); raw = jload(self.p("pairs.json.gz"))
        pairs = list(itertools.combinations(V, 2))
        old = {p: span(raw["|".join(p)], a0, a1) for p in pairs}
        works = {c: span(raw[c], a0, a1) for c in V}
        nbr = {c: set() for c in V}
        for (x, y), n in old.items():
            if n >= 5: nbr[x].add(y); nbr[y].add(x)
        holes = [p for p in pairs if old[p] <= 2]
        idx = {c: i for i, c in enumerate(V)}
        def bridges(x, y):  # сильнейшие мосты: X с обеими сторонами связан многими статьями
            common = nbr[x] & nbr[y]
            key = lambda w: -min(old[tuple(sorted((x, w), key=idx.get))], old[tuple(sorted((y, w), key=idx.get))])
            return [names[w] for w in sorted(common, key=key)[:3]]
        rows = [dict(a=x, b=y, old=old[(x, y)],
                     hole=sum(1 / math.log(len(nbr[w])) for w in nbr[x] & nbr[y] if len(nbr[w]) > 1),
                     pop=math.log1p(works[x]) + math.log1p(works[y]), bridges=bridges(x, y)) for x, y in holes]
        return names, raw, rows

    def table(self, rows, y, extra=None):
        S = {"Hole": np.array([r["hole"] for r in rows]), "популярность": np.array([r["pop"] for r in rows]),
             "случайный выбор": np.random.default_rng(0).random(len(rows))}
        if extra: S["смесь Hole+популярность"] = ranks(S["Hole"]) + ranks(S["популярность"])
        K = max(1, len(rows) // 10); M = int(y.sum())
        self.say("| метод | точность топ-10% | лучше случая | AUC | p против случая |\n|---|---|---|---|---|")
        for nm, s in S.items():
            i = np.argsort(-s, kind="stable")[:K]; k = int(y[i].sum())
            self.say(f"| {nm} | {y[i].mean():.1%} ({k}/{K}) | {y[i].mean() / y.mean():.2f}× | {auc(s, y):.3f} | {hyper_p(k, K, M, len(rows)):.1e} |")
        r = np.random.default_rng(1); d = {nm: [] for nm in S if nm not in ("Hole", "популярность", "случайный выбор")}
        d["Hole"] = []
        for _ in range(1000):
            i = r.integers(0, len(rows), len(rows)); base = auc(S["популярность"][i], y[i])
            for nm in d: d[nm].append(auc(S[nm][i], y[i]) - base)
        k1 = int(y[np.argsort(-S["Hole"], kind="stable")[:K]].sum()); p1 = hyper_p(k1, K, M, len(rows))
        verdict = {"случай": p1 < 0.01}
        self.say(f"\nHole лучше случая: p = {p1:.1e} → {'ПОДТВЕРЖДЕНО' if p1 < 0.01 else 'НЕ ПОДТВЕРЖДЕНО'}")
        for nm, v in d.items():
            lo, hi = np.percentile(v, [2.5, 97.5]); verdict[nm] = lo > 0
            self.say(f"{nm} лучше популярности: {auc(S[nm], y) - auc(S['популярность'], y):+.3f} AUC "
                     f"(интервал {lo:+.3f} … {hi:+.3f}) → {'ПОДТВЕРЖДЕНО' if lo > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")
        return verdict

    # ------------------------------------------------------------ 4. проверка на прошлом
    def backtest(self):
        names, raw, rows = self.score(2000, 2014)
        rows.sort(key=lambda r: -r["hole"]); K = max(1, len(rows) // 10)
        self.say(f"# {self.a.field}: проверка на прошлом (2000–2014 → 2017–2024)\n")
        self.say(f"Печать предрегистрации: {sha(jload(self.p('prereg.json')))}")
        self.say(f"ПЕЧАТЬ прогноза до раскрытия будущего: {sha([[r['a'], r['b']] for r in rows[:K]])}")
        y = np.array([span(raw[f"{r['a']}|{r['b']}"], 2017, 2024) >= 10 for r in rows], float)
        self.say(f"\nДыр до 2015: {len(rows)}; стали темой в 2017–2024: {int(y.sum())} ({y.mean():.2%})\n")
        self.table(rows, y, extra=True)
        self.say("\nСбывшиеся предсказания Hole из топ-10%:")
        hits = sorted([r for r, v in zip(rows[:K], y[:K]) if v], key=lambda r: -span(raw[f"{r['a']}|{r['b']}"], 2017, 2024))
        for r in hits[:15]:
            self.say(f"- {names[r['a']]} + {names[r['b']]}: {r['old']} → {span(raw[r['a'] + '|' + r['b']], 2017, 2024)} статей"
                     f" (мосты: {', '.join(r['bridges'])})")
        self.save("backtest")

    # ------------------------------------------------------------ 5. свежий прогноз
    def forecast(self):
        names, raw, rows = self.score(2010, 2024)
        rows.sort(key=lambda r: -r["hole"]); K = max(1, len(rows) // 10)
        plan = {"дата": time.strftime("%Y-%m-%d"), "данные": "2010-2024; 2025-2026 ещё не скачаны",
                "ранний_признак": ">= 3 совместных статей за 2025-2026",
                "H4": "топ-10% Hole чаще получают ранний признак, чем случайные дыры и чем топ-10% популярности",
                "прогноз_топ10": [r["a"] + "|" + r["b"] for r in rows[:K]]}
        jsave(plan, self.p("forecast.json")); jsave(rows, self.p("forecast_rows.json.gz"))
        self.say(f"[forecast] дыр на 2024 год: {len(rows)}. ПЕЧАТЬ ПРОГНОЗА: {sha(plan)}")

    # ------------------------------------------------------------ 6. проверка на 2025-2026
    def check(self):
        names = self.concepts(); rows = jload(self.p("forecast_rows.json.gz")); path = self.p("recent.json.gz")
        if not os.path.exists(path):
            def work(r):
                d = get(f"{API}/works?filter=concepts.id:{r['a']},concepts.id:{r['b']},publication_year:2025-2026&per_page=1&select=id")
                return r["a"] + "|" + r["b"], d["meta"]["count"]
            with ThreadPoolExecutor(8) as ex: jsave(dict(ex.map(work, rows)), path)
        rec = jload(path); K = max(1, len(rows) // 10)
        y = np.array([rec[r["a"] + "|" + r["b"]] >= 3 for r in rows], float)
        self.say(f"# {self.a.field}: проверка свежего прогноза на 2025–2026\n")
        self.say(f"Печать прогноза: {sha(jload(self.p('forecast.json')))}")
        self.say(f"Дыр на 2024 год: {len(rows)}; начали закрываться в 2025–2026: {int(y.sum())} ({y.mean():.2%})\n")
        self.table(rows, y)
        for title, ok in (("✅ Уже начали сбываться", True), ("🔓 Ещё открыты — новые гипотезы", False)):
            self.say(f"\n{title}:")
            sel = [r for r in rows[:K] if (rec[r['a'] + '|' + r['b']] >= 3) == ok]
            if ok: sel.sort(key=lambda r: -rec[r["a"] + "|" + r["b"]])
            for r in sel[:15]:
                self.say(f"- {names[r['a']]} + {names[r['b']]} | до 2024: {r['old']} | 2025–26: {rec[r['a'] + '|' + r['b']]}"
                         f" | мосты: {', '.join(r['bridges'])}")
        self.save("forecast_check")

    def save(self, kind):
        open(os.path.join(self.res, f"{self.a.field}_{kind}.md"), "w").write("\n".join(self.out) + "\n"); self.out = []


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("step", choices=["vocab", "prereg", "fetch", "backtest", "forecast", "check", "run"])
    ap.add_argument("--field", required=True, help="короткое имя области, например materials")
    ap.add_argument("--seed", help="ID понятия области в OpenAlex, например C192562407 (Materials science)")
    ap.add_argument("--n", type=int, default=300, help="число понятий")
    ap.add_argument("--min-works", type=int, default=3000, help="минимум статей понятия в области за 2000-2014")
    ap.add_argument("--vocab-years", default="2000-2014", help="годы для словаря")
    ap.add_argument("--min-level", type=int, default=3, help="минимальный уровень понятия OpenAlex")
    ap.add_argument("--include", help="ID понятий, которые включить обязательно, через запятую")
    ap.add_argument("--rng", type=int, default=2016, help="зерно случайного выбора понятий")
    a = ap.parse_args(); f = Field(a)
    steps = ["vocab", "prereg", "fetch", "backtest", "forecast", "check"] if a.step == "run" else [a.step]
    for s in steps:
        getattr(f, s)()


if __name__ == "__main__":
    main()
