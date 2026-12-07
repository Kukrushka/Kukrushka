#!/usr/bin/env python3
"""«Айсберг мира»: дыры между этажами устройства мира — от квантового до космического.

  python3 iceberg.py vocab      по 35 понятий на каждый из 8 этажей (только данные 2000-2014) -> печать правил
  python3 iceberg.py fetch      совместные статьи всех пар, 2000-2024 по годам
  python3 iceberg.py backtest   2000-2014 -> 2017-2024: проверка гипотез + карта айсберга
  python3 iceberg.py forecast   2010-2024 -> печать прогноза мостов на 2025-2026
  python3 iceberg.py recent     скачать 2025-2026 для дыр прогноза
  python3 iceberg.py check      проверить прогноз
"""
import itertools, math, os, random, sys, time
from concurrent.futures import ThreadPoolExecutor
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import API, STOP, GENERIC, get, group, levels, jload, jsave, sha, span, auc, hyper_p

HERE = os.path.dirname(os.path.abspath(__file__)); D = os.path.join(HERE, "data", "iceberg"); R = os.path.join(HERE, "results")
os.makedirs(D, exist_ok=True)
FLOORS = [("1 квантовый мир", ["C109214941", "C33332235", "C3079626", "C115047598", "C117137515", "C121040770"]),  # частицы, теорфизика, КЭД, КТП, КХД, запутанность
          ("2 атомы и ядра", ["C184779094", "C185544564"]),                        # атомная, ядерная физика
          ("3 вещество и молекулы", ["C147789679", "C26873012", "C178790620"]),    # физхимия, конденсированное состояние, органика
          ("4 клетка", ["C153911025", "C95444343", "C55493867"]),                  # молекулярная, клеточная биология, биохимия
          ("5 организм", ["C42407357", "C169760540", "C90856448"]),                # физиология, нейронауки, зоология
          ("6 общество", ["C144024400", "C162324750", "C149923435", "C19165224", "C77805123", "C50522688"]),  # социология, экономика, демография, антропология, соцпсихология, экономический рост
          ("7 планета", ["C127313418", "C91586092", "C111368507", "C18903297", "C49204034"]),  # геология, атмосфера, океан, экология, климат
          ("8 космос", ["C44870925", "C1276947", "C26405456"])]                    # астрофизика, астрономия, космология
PER, EDGE, HOLE, SHARE = 35, 5, 2, 0.2
# уточнение в скобках допускается только из этого списка (иначе это ошибка разметки OpenAlex, вроде «Star (game theory)»)
QUAL = {"physics", "particle physics", "chemistry", "biochemistry", "biology", "genetics", "astronomy", "geology", "ecology",
        "environmental", "economics", "matter", "thermodynamics", "periodic table", "anatomy", "psychology", "stratigraphy",
        "electrochemistry", "fluid", "agriculture", "meteorology", "cosmology", "neuroscience", "medicine"}
import re
def qual_ok(nm):
    m = re.search(r"\(([^)]*)\)", nm); return not m or m.group(1).lower() in QUAL
out = []
def say(s=""): print(s, flush=True); out.append(s)
P = lambda n: os.path.join(D, n)


def vocab():
    seeds = {s for _, ss in FLOORS for s in ss}; share = {}
    for fi, (name, ss) in enumerate(FLOORS):
        for s in ss:
            for c, n in group(f"concepts.id:{s}").items():
                if c not in seeds: share.setdefault(c, {}).setdefault(fi, 0); share[c][fi] = max(share[c][fi], n)
    info = levels(list(share)); best = {f: [] for f in range(len(FLOORS))}
    for c, by in share.items():
        nm, lv, wc = info.get(c, ("", 0, 1))
        if lv not in (2, 3) or nm in GENERIC or STOP.search(nm) or wc < 500 or not qual_ok(nm): continue
        f, n = max(by.items(), key=lambda z: z[1]); fr = n / wc
        if fr >= SHARE: best[f].append((n, c, nm, round(fr, 3)))
    floors = {}
    for f, (name, ss) in enumerate(FLOORS):
        floors[name] = [f"{c} {nm}" for n, c, nm, fr in sorted(best[f], reverse=True)[:PER]]
        say(f"{name}: {len(floors[name])} понятий — " + ", ".join(x.split(' ', 1)[1] for x in floors[name][:8]) + " …")
    p = {"вопрос": "Где между этажами устройства мира (квант → атом → вещество → клетка → организм → общество → планета → космос) появляются новые мосты, и предсказывает ли их Hole?",
         "этажи": floors, "семена": {n: ss for n, ss in FLOORS},
         "отбор": f"на этаж до {PER} понятий уровня 2-3 OpenAlex, чаще всего встречавшихся с семенами этажа в 2000-2014, доля статей с семенем >= 20%, уточнение в скобках только из списка QUAL, понятие отнесено к этажу с наибольшим счётчиком",
         "дыра": f"пара понятий с РАЗНЫХ этажей, <= {HOLE} совместных статей в окне прошлого",
         "ребро": f">= {EDGE} совместных статей в окне прошлого (граф по всем понятиям всех этажей)",
         "Hole": "Адамик-Адар: сумма 1/log(степень) общих соседей", "популярность": "произведение числа статей двух понятий в прошлом",
         "проверка_на_прошлом": "2000-2014 -> событие: >= 10 совместных статей в 2017-2024",
         "свежий_прогноз": "2010-2024 -> событие: >= 3 совместных статей в 2025-2026",
         "H1": "доля событий у дыр между соседними этажами (разница 1) выше, чем между далёкими (разница >= 3), Фишер односторонний p < 0.01",
         "H2_главная": "AUC(Hole) - AUC(популярность) > 0 на межэтажных дырах, 95% бутстрэп (2000 повторов, зерно 7) не включает 0",
         "H3": "топ-10% межэтажных дыр по Hole: доля событий выше общей, гипергеометрический p < 0.01",
         "проверяется": "H1-H3 на прошлом и отдельно в свежем прогнозе"}
    jsave(p, P("prereg.json")); say(f"ПЕЧАТЬ ПРАВИЛ: {sha(p)}")


def concepts():
    p = jload(P("prereg.json")); fl = {}
    names = {}
    for i, (name, cs) in enumerate(p["этажи"].items()):
        for l in cs: c, nm = l.split(" ", 1); fl[c] = i; names[c] = nm
    return fl, names, list(p["этажи"])


def fetch():
    fl, names, _ = concepts(); C = sorted(fl); path = P("pairs.json.gz"); res = jload(path) if os.path.exists(path) else {}
    jobs = [c for c in C if c not in res] + [f"{a}|{b}" for a, b in itertools.combinations(C, 2) if f"{a}|{b}" not in res]
    def work(k):
        f = ",".join(f"concepts.id:{z}" for z in k.split("|"))
        d = get(f"{API}/works?filter={f},publication_year:2000-2024&group_by=publication_year&per_page=200")
        return k, {g["key"]: g["count"] for g in d["group_by"]}
    t0 = time.time()
    with ThreadPoolExecutor(8) as ex:
        for i, (k, y) in enumerate(ex.map(work, jobs)):
            res[k] = y
            if i % 5000 == 4999: jsave(res, path); say(f"[fetch] {i + 1}/{len(jobs)} за {time.time() - t0:.0f} с")
    jsave(res, path); say(f"[fetch] готово: {len(res)} за {time.time() - t0:.0f} с")


def table(y0, y1):
    fl, names, fn = concepts(); C = sorted(fl); d = jload(P("pairs.json.gz"))
    W = {(a, b): span(d[f"{a}|{b}"], y0, y1) for a, b in itertools.combinations(C, 2)}
    adj = {c: set() for c in C}
    for (a, b), n in W.items():
        if n >= EDGE: adj[a].add(b); adj[b].add(a)
    single = {c: span(d[c], y0, y1) for c in C}; rows = []
    for (a, b), n in W.items():
        if fl[a] == fl[b] or n > HOLE: continue
        rows.append({"a": a, "b": b, "fa": fl[a], "fb": fl[b], "gap": abs(fl[a] - fl[b]), "past": n,
                     "hole": sum(1 / math.log(len(adj[z])) for z in adj[a] & adj[b] if len(adj[z]) > 1),
                     "pop": single[a] * single[b], "na": names[a], "nb": names[b]})
    return rows, fn, d


def boot(s1, s2, y, n=2000):
    rng = np.random.default_rng(7); diffs = []
    for _ in range(n):
        i = rng.integers(0, len(y), len(y)); yy = y[i]
        if 0 < yy.sum() < len(yy): diffs.append(auc(s1[i], yy) - auc(s2[i], yy))
    return np.percentile(diffs, [2.5, 97.5])


def fisher_p(a, n1, b, n2):  # P(доля в группе 1 так высока или выше) при общих событиях
    M = a + b; N = n1 + n2; return hyper_p(a, n1, M, N)


def evaluate(rows, y, fn, label):
    y = np.asarray(y, int); M = int(y.sum()); N = len(rows)
    say(f"Межэтажных дыр: {N}; стали мостами: {M} ({100 * M / N:.2f}%)\n")
    if not 0 < M < N: say("Событий нет (или все — события): сравнивать не на чем."); return
    say("Карта айсберга — доля дыр, ставших мостами (%), по парам этажей:\n")
    k = len(fn); say("| | " + " | ".join(f[:1] for f in fn) + " |\n|" + "---|" * (k + 1))
    for i in range(k):
        cells = []
        for j in range(k):
            if j <= i: cells.append("·"); continue
            m = [t for t, r in enumerate(rows) if {r["fa"], r["fb"]} == {i, j}]
            cells.append(f"{100 * y[m].mean():.1f}" if m else "—")
        say(f"| {fn[i]} | " + " | ".join(cells) + " |")
    say("\nПо расстоянию между этажами:\n\n| разница этажей | дыр | мостов | доля |\n|---|---|---|---|")
    for g in range(1, k):
        m = [t for t, r in enumerate(rows) if r["gap"] == g]
        if m: say(f"| {g} | {len(m)} | {int(y[m].sum())} | {100 * y[m].mean():.2f}% |")
    near = [t for t, r in enumerate(rows) if r["gap"] == 1]; far = [t for t, r in enumerate(rows) if r["gap"] >= 3]
    p1 = fisher_p(int(y[near].sum()), len(near), int(y[far].sum()), len(far))
    say(f"\nH1 (соседние этажи чаще далёких): {100 * y[near].mean():.2f}% против {100 * y[far].mean():.2f}%, p = {p1:.2g} → {'ПОДТВЕРЖДЕНО' if p1 < 0.01 else 'НЕ ПОДТВЕРЖДЕНО'}")
    S = {s: np.array([r[s] for r in rows], float) for s in ("hole", "pop")}
    lo, hi = boot(S["hole"], S["pop"], y)
    say(f"H2 (главная, Hole лучше популярности): AUC Hole {auc(S['hole'], y):.3f}, популярность {auc(S['pop'], y):.3f}, "
        f"разница 95% [{lo:+.3f}, {hi:+.3f}] → {'ПОДТВЕРЖДЕНО' if lo > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")
    K = max(1, N // 10); top = np.argsort(-S["hole"], kind="stable")[:K]; hit = int(y[top].sum()); ph = hyper_p(hit, K, M, N)
    say(f"H3 (топ-10% по Hole лучше случая): {hit}/{K} = {hit / K / (M / N):.2f}× случая, p = {ph:.2g} → {'ПОДТВЕРЖДЕНО' if ph < 0.01 else 'НЕ ПОДТВЕРЖДЕНО'}\n")
    say(f"Топ-15 по Hole ({label}):")
    for i in np.argsort(-S["hole"], kind="stable")[:15]:
        r = rows[i]; say(f"- [{fn[r['fa']][2:]} ↔ {fn[r['fb']][2:]}] {r['na']} + {r['nb']}{' ✓' if y[i] else ''}")


def backtest():
    rows, fn, d = table(2000, 2014)
    say("# Айсберг мира: мосты между этажами (2000–2014 → 2017–2024)\n")
    say(f"Печать правил: {sha(jload(P('prereg.json')))}\n")
    y = [span(d[f"{r['a']}|{r['b']}"], 2017, 2024) >= 10 for r in rows]
    evaluate(rows, y, fn, "что стало мостом к 2024")
    write("iceberg_backtest.md")


def forecast():
    rows, fn, d = table(2010, 2024)
    rows.sort(key=lambda r: (-r["hole"], r["a"], r["b"]))
    f = {"печать_правил": sha(jload(P("prereg.json"))), "окно": "2010-2024 -> 2025-2026",
         "дыры": [[r["a"], r["b"]] for r in rows], "топ50": [f"{r['na']} + {r['nb']}" for r in rows[:50]]}
    jsave(f, P("forecast.json")); say(f"межэтажных дыр: {len(rows)}. ПЕЧАТЬ ПРОГНОЗА: {sha(f)}")
    for x in f["топ50"][:15]: say("  - " + x)


def recent():
    f = jload(P("forecast.json")); path = P("recent.json.gz"); res = jload(path) if os.path.exists(path) else {}
    jobs = [k for k in ("|".join(p) for p in f["дыры"]) if k not in res]
    def work(k):
        a, b = k.split("|")
        d = get(f"{API}/works?filter=concepts.id:{a},concepts.id:{b},publication_year:2025-2026&group_by=publication_year&per_page=200")
        return k, {g["key"]: g["count"] for g in d["group_by"]}
    t0 = time.time()
    with ThreadPoolExecutor(8) as ex:
        for i, (k, y) in enumerate(ex.map(work, jobs)):
            res[k] = y
            if i % 5000 == 4999: jsave(res, path); say(f"[recent] {i + 1}/{len(jobs)} за {time.time() - t0:.0f} с")
    jsave(res, path); say(f"[recent] готово: {len(res)} за {time.time() - t0:.0f} с")


def check():
    f = jload(P("forecast.json")); rec = jload(P("recent.json.gz"))
    rows, fn, d = table(2010, 2024); keep = {f"{a}|{b}" for a, b in f["дыры"]}
    rows = [r for r in rows if f"{r['a']}|{r['b']}" in keep]
    say("# Айсберг мира: свежий прогноз мостов (2010–2024 → 2025–2026)\n")
    say(f"Печать правил: {f['печать_правил']}  \nПечать прогноза: {sha(f)}\n")
    y = [span(rec[f"{r['a']}|{r['b']}"], 2025, 2026) >= 3 for r in rows]
    evaluate(rows, y, fn, "что стало мостом в 2025–2026")
    write("iceberg_forecast_check.md")


def write(name):
    with open(os.path.join(R, name), "w") as fh: fh.write("\n".join(out) + "\n")


if __name__ == "__main__":
    {"vocab": vocab, "fetch": fetch, "backtest": backtest, "forecast": forecast, "recent": recent, "check": check}[sys.argv[1]]()
