#!/usr/bin/env python3
"""Тест «ИИ × другие области»: дыры между понятиями ИИ и медицины, материалов, криптографии.

  python3 cross.py prereg     выбрать понятия (зерно 2027) и запечатать правила
  python3 cross.py fetch      скачать совместные статьи 2000-2024 для всех пар ИИ × другие
  python3 cross.py backtest   прогноз по 2000-2014 -> проверка на 2017-2024
  python3 cross.py forecast   прогноз по 2010-2024 -> печать
  python3 cross.py check      скачать 2025-2026 и проверить прогноз
Соседи берутся из графов внутри областей (уже скачаны) и из пар ИИ × другие.
"""
import itertools, math, os, random, sys, time
from concurrent.futures import ThreadPoolExecutor
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import API, get, jload, jsave, sha, span, auc, hyper_p

HERE = os.path.dirname(os.path.abspath(__file__)); D = os.path.join(HERE, "data", "cross"); R = os.path.join(HERE, "results")
os.makedirs(D, exist_ok=True)
FIELDS = {"ai": ("data/ai/prereg.json", "data/ai/pairs.json.gz", 100),
          "medicine": ("data/prereg_300.json", "data/pairs_300.json.gz", 100),
          "materials": ("data/materials/prereg.json", "data/materials/pairs.json.gz", 100),
          "crypto": ("data/crypto/prereg.json", "data/crypto/pairs.json.gz", 50)}
out = []
def say(s=""): print(s, flush=True); out.append(s)


def prereg():
    rnd = random.Random(2027); pick = {}
    for f, (p, _, n) in FIELDS.items():
        cs = jload(os.path.join(HERE, p))["понятия"]; pick[f] = sorted(rnd.sample(cs, min(n, len(cs))))
    pre = {"вопрос": "Находит ли Hole дыры между ИИ и другими областями (медицина, материалы, криптография) лучше случая и популярности?",
           "дыра": "пара ИИ × другое: <= 2 совместных статей в окне прошлого", "ребро": ">= 5 совместных статей",
           "проверка_на_прошлом": "2000-2014 -> >= 10 статей в 2017-2024",
           "свежий_прогноз": "2010-2024 -> >= 3 статей в 2025-2026",
           "соседи": "внутри областей и ИИ × другие (пары между не-ИИ областями не учитываются)",
           "понятия": pick}
    jsave(pre, os.path.join(D, "prereg.json")); say(f"ПЕЧАТЬ ПРЕДРЕГИСТРАЦИИ: {sha(pre)}; пар ИИ × другие: {100 * 250}")


def concepts():
    pre = jload(os.path.join(D, "prereg.json"))["понятия"]
    return {f: {l.split(" ", 1)[0]: l.split(" ", 1)[1] for l in pre[f]} for f in pre}


def cross_pairs(C):
    return [(a, b) for a in C["ai"] for f in ("medicine", "materials", "crypto") for b in C[f]]


def fetch():
    C = concepts(); path = os.path.join(D, "pairs.json.gz"); res = jload(path) if os.path.exists(path) else {}
    jobs = [p for p in cross_pairs(C) if "|".join(p) not in res]
    def work(p):
        d = get(f"{API}/works?filter=concepts.id:{p[0]},concepts.id:{p[1]},publication_year:2000-2024&group_by=publication_year&per_page=200")
        return "|".join(p), {g["key"]: g["count"] for g in d["group_by"]}
    t0 = time.time()
    with ThreadPoolExecutor(8) as ex:
        for i, (k, y) in enumerate(ex.map(work, jobs)):
            res[k] = y
            if i % 5000 == 4999: jsave(res, path); say(f"[fetch] {i + 1}/{len(jobs)} за {time.time() - t0:.0f} с")
    jsave(res, path); say(f"[fetch] готово: {len(res)} за {time.time() - t0:.0f} с")


def graph(a0, a1):
    C = concepts(); names = {c: n for f in C for c, n in C[f].items()}; field = {c: f for f in C for c in C[f]}
    co = {}
    for f, (_, p, _) in FIELDS.items():
        raw = jload(os.path.join(HERE, p)); cs = list(C[f])
        for x, y in itertools.combinations(cs, 2):
            d = raw.get(f"{x}|{y}", raw.get(f"{y}|{x}"))
            if d is not None: co[frozenset((x, y))] = d
        if f == "ai": works = {c: span(raw[c], a0, a1) for c in cs}
        else: works.update({c: span(raw[c], a0, a1) for c in cs})
    xr = jload(os.path.join(D, "pairs.json.gz"))
    for k, d in xr.items(): co[frozenset(k.split("|"))] = d
    old = {k: span(d, a0, a1) for k, d in co.items()}
    nbr = {c: set() for c in names}
    for k, n in old.items():
        if n >= 5: x, y = tuple(k); nbr[x].add(y); nbr[y].add(x)
    rows = []
    for a, b in cross_pairs(C):
        o = old[frozenset((a, b))]
        if o > 2: continue
        common = nbr[a] & nbr[b]
        br = sorted(common, key=lambda w: -min(old[frozenset((a, w))], old[frozenset((b, w))]))[:3]
        rows.append(dict(a=a, b=b, field=field[b], old=o, bridges=[names[w] for w in br],
                         hole=sum(1 / math.log(len(nbr[w])) for w in common if len(nbr[w]) > 1),
                         pop=math.log1p(works[a]) + math.log1p(works[b])))
    rows.sort(key=lambda r: -r["hole"]); return names, xr, rows


def table(rows, y):
    S = {"Hole": np.array([r["hole"] for r in rows]), "популярность": np.array([r["pop"] for r in rows]),
         "случайный выбор": np.random.default_rng(0).random(len(rows))}
    K = max(1, len(rows) // 10); M = int(y.sum())
    say("| метод | точность топ-10% | лучше случая | AUC | p против случая |\n|---|---|---|---|---|")
    for nm, s in S.items():
        i = np.argsort(-s, kind="stable")[:K]; k = int(y[i].sum())
        say(f"| {nm} | {y[i].mean():.1%} ({k}/{K}) | {y[i].mean() / y.mean():.2f}× | {auc(s, y):.3f} | {hyper_p(k, K, M, len(rows)):.1e} |")
    r = np.random.default_rng(1); d = []
    for _ in range(1000):
        i = r.integers(0, len(rows), len(rows)); d.append(auc(S["Hole"][i], y[i]) - auc(S["популярность"][i], y[i]))
    lo, hi = np.percentile(d, [2.5, 97.5])
    say(f"\nHole лучше популярности: {auc(S['Hole'], y) - auc(S['популярность'], y):+.3f} AUC (интервал {lo:+.3f} … {hi:+.3f})"
        f" → {'ПОДТВЕРЖДЕНО' if lo > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")


def backtest():
    names, xr, rows = graph(2000, 2014); K = max(1, len(rows) // 10)
    say("# ИИ × другие области: проверка на прошлом (2000–2014 → 2017–2024)\n")
    say(f"ПЕЧАТЬ прогноза: {sha([[r['a'], r['b']] for r in rows[:K]])}")
    y = np.array([span(xr[f"{r['a']}|{r['b']}"], 2017, 2024) >= 10 for r in rows], float)
    say(f"Дыр ИИ × другие до 2015: {len(rows)}; стали темой: {int(y.sum())} ({y.mean():.2%})\n"); table(rows, y)
    say("\nСбывшиеся предсказания Hole (топ-10%):")
    hits = sorted([r for r, v in zip(rows[:K], y[:K]) if v], key=lambda r: -span(xr[f"{r['a']}|{r['b']}"], 2017, 2024))
    for r in hits[:15]:
        say(f"- [{r['field']}] {names[r['a']]} + {names[r['b']]}: {r['old']} → {span(xr[r['a'] + '|' + r['b']], 2017, 2024)}"
            f" (мосты: {', '.join(r['bridges'])})")
    open(os.path.join(R, "cross_backtest.md"), "w").write("\n".join(out) + "\n")


def forecast():
    names, xr, rows = graph(2010, 2024); K = max(1, len(rows) // 10)
    plan = {"данные": "2010-2024; 2025-2026 ещё не скачаны", "прогноз_топ10": [r["a"] + "|" + r["b"] for r in rows[:K]]}
    jsave(plan, os.path.join(D, "forecast.json")); jsave(rows, os.path.join(D, "forecast_rows.json.gz"))
    say(f"[forecast] дыр ИИ × другие на 2024 год: {len(rows)}. ПЕЧАТЬ ПРОГНОЗА: {sha(plan)}")


def check():
    C = concepts(); names = {c: n for f in C for c, n in C[f].items()}
    rows = jload(os.path.join(D, "forecast_rows.json.gz")); path = os.path.join(D, "recent.json.gz")
    if not os.path.exists(path):
        def work(r):
            d = get(f"{API}/works?filter=concepts.id:{r['a']},concepts.id:{r['b']},publication_year:2025-2026&per_page=1&select=id")
            return r["a"] + "|" + r["b"], d["meta"]["count"]
        with ThreadPoolExecutor(8) as ex: jsave(dict(ex.map(work, rows)), path)
    rec = jload(path); K = max(1, len(rows) // 10)
    y = np.array([rec[r["a"] + "|" + r["b"]] >= 3 for r in rows], float)
    say("# ИИ × другие области: проверка свежего прогноза на 2025–2026\n")
    say(f"Печать прогноза: {sha(jload(os.path.join(D, 'forecast.json')))}")
    say(f"Дыр на 2024 год: {len(rows)}; начали закрываться: {int(y.sum())} ({y.mean():.2%})\n"); table(rows, y)
    for title, ok in (("✅ Уже начали сбываться", True), ("🔓 Ещё открыты — новые гипотезы", False)):
        say(f"\n{title}:")
        sel = [r for r in rows[:K] if (rec[r['a'] + '|' + r['b']] >= 3) == ok]
        if ok: sel.sort(key=lambda r: -rec[r["a"] + "|" + r["b"]])
        for r in sel[:20]:
            say(f"- [{r['field']}] {names[r['a']]} + {names[r['b']]} | до 2024: {r['old']} | 2025–26: {rec[r['a'] + '|' + r['b']]}"
                f" | мосты: {', '.join(r['bridges'])}")
    open(os.path.join(R, "cross_forecast_check.md"), "w").write("\n".join(out) + "\n")


if __name__ == "__main__":
    os.chdir(HERE); globals()[sys.argv[1]]()
