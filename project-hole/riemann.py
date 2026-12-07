#!/usr/bin/env python3
"""Hole вокруг гипотезы Римана: какие ещё не встреченные связи «созрели»?

Понятия OpenAlex здесь не годятся: «Riemann hypothesis» ставится на статьи про Riemann solver,
стоматологию и т. п. Поэтому словарь — точные фразы в названиях и аннотациях (title_and_abstract.search),
выбранные ДО скачивания.

  python3 riemann.py prereg    словарь и правила → data/riemann/prereg.json (печать, коммит)
  python3 riemann.py fetch     совместные статьи 2000–2024 по годам
  python3 riemann.py backtest  2000–2014 → 2017–2024 (H1, H2)
  python3 riemann.py forecast  2010–2024 → печать прогноза (коммит ДО скачивания 2025–2026)
  python3 riemann.py check     2025–2026: проверка прогноза; список мостов на 2027–2028 (печать)
"""
import itertools, math, os, sys, time, urllib.parse
from concurrent.futures import ThreadPoolExecutor
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import get, jload, jsave, sha, span, auc, hyper_p, ranks, API

R = os.path.dirname(os.path.abspath(__file__))
D = os.path.join(R, "data", "riemann"); os.makedirs(D, exist_ok=True)
P = lambda n: os.path.join(D, n)

# ядро: сама гипотеза и её прямые формулировки/подходы
CORE = ["riemann hypothesis", "riemann zeta", "zeta zeros", "critical line", "l-functions", "dirichlet l-function",
        "prime number theorem", "distribution of primes", "explicit formula", "lindelöf hypothesis",
        "generalized riemann hypothesis", "mertens function", "möbius function", "dirichlet series",
        "de bruijn-newman", "li's criterion", "nyman-beurling", "robin's inequality", "zero density",
        "pair correlation", "mollifier", "hilbert-pólya", "berry-keating", "selberg trace formula"]
# соседние области математики и физики, через которые к гипотезе подходили или могли бы подойти
OTHER = ["random matrix", "gaussian unitary ensemble", "quantum chaos", "level spacing", "determinantal point process",
         "sine kernel", "coulomb gas", "free probability", "fredholm determinant", "painlevé", "riemann-hilbert problem",
         "orthogonal polynomials", "toeplitz determinant", "integrable system", "schrödinger operator", "dirac operator",
         "sturm-liouville", "scattering theory", "de branges", "entire function", "laguerre-pólya", "jensen polynomials",
         "hyperbolic polynomials", "lee-yang", "fisher zeros", "statistical mechanics", "bose gas", "spin chain",
         "pt-symmetric", "non-hermitian hamiltonian", "black hole", "conformal field theory", "string theory",
         "noncommutative geometry", "adele", "function field", "finite field", "weil conjectures", "modular form",
         "maass form", "eisenstein series", "automorphic form", "langlands", "elliptic curve", "ihara zeta",
         "ramanujan graph", "expander graph", "dynamical zeta function", "transfer operator", "hyperbolic surface",
         "quantum ergodicity", "quantum computing", "entanglement", "machine learning", "neural network",
         "interactive theorem prover", "multifractal", "branching random walk", "gaussian multiplicative chaos",
         "spin glass", "large deviations"]
TERMS = CORE + OTHER
PAST, FUT = (2000, 2014), (2017, 2024)
EDGE, HOLE_MAX, EVENT_BT, EVENT_NEW, EVENT_2027 = 3, 2, 3, 2, 2


def q(*phrases):
    f = ",".join("title_and_abstract.search:" + urllib.parse.quote(f'"{p}"') for p in phrases)
    return f"{API}/works?filter={f},publication_year:2000-2026&group_by=publication_year&per_page=200"


def prereg():
    pre = {"вопрос": "Какие пары понятий вокруг гипотезы Римана, почти не встречавшиеся вместе, начнут изучаться вместе?",
           "дата": time.strftime("%Y-%m-%d"), "данные": "OpenAlex, точная фраза в названии или аннотации (title_and_abstract.search)",
           "ядро": CORE, "соседи": OTHER,
           "ребро": f">= {EDGE} совместных статей в окне прошлого", "дыра": f"<= {HOLE_MAX} совместных статей в окне прошлого",
           "проверка_на_прошлом": f"прошлое {PAST}, будущее {FUT}, событие >= {EVENT_BT} совместных статей",
           "свежий_прогноз": f"прошлое 2010-2024, печать до скачивания 2025-2026, событие >= {EVENT_NEW} статей за 2025-2026 "
                             "(маленькая область и неполный 2026 год — поэтому порог 2, а не 3)",
           "список_2027": f"дыры с участием ядра, не получившие события в 2025-2026; первые 30 по Hole; событие >= {EVENT_2027} статей за 2027-2028",
           "H1": "топ-10% Hole лучше случая, p < 0.01",
           "H2": "AUC(Hole) - AUC(популярность) > 0, 95% бутстрэп-интервал выше 0",
           "оценки": "Hole = Адамик–Адар по общим соседям (рёбра >= 3 статей); популярность = log(1+статей A) + log(1+статей B)",
           "оговорки": ["фразовый поиск пропускает синонимы и ловит случайные упоминания",
                        "в OpenAlex много любительских «доказательств» гипотезы Римана (Zenodo, препринты) — они тоже считаются",
                        "событие значит «начали изучать вместе», а не «это правда»"]}
    jsave(pre, P("prereg.json")); print(f"[prereg] {len(TERMS)} фраз, {len(TERMS) * (len(TERMS) - 1) // 2} пар. ПЕЧАТЬ: {sha(pre)}")


def fetch():
    path = P("pairs.json.gz"); res = jload(path) if os.path.exists(path) else {}
    jobs = [j for j in [(t,) for t in TERMS] + list(itertools.combinations(TERMS, 2)) if "|".join(j) not in res]
    def work(j):
        d = get(q(*j))
        return "|".join(j), {int(g["key"]): g["count"] for g in d["group_by"]}
    t0 = time.time()
    with ThreadPoolExecutor(8) as ex:
        for i, (k, y) in enumerate(ex.map(work, jobs)):
            # 2025-2026 не сохраняем, пока прогноз не запечатан
            res[k] = {str(yr): c for yr, c in y.items() if yr <= 2024}
            if i % 1000 == 999: jsave(res, path); print(f"[fetch] {i + 1}/{len(jobs)} за {time.time() - t0:.0f} с", flush=True)
    jsave(res, path); print(f"[fetch] {len(res)} записей за {time.time() - t0:.0f} с")


def score(a0, a1):
    raw = jload(P("pairs.json.gz")); pairs = list(itertools.combinations(TERMS, 2))
    old = {p: span(raw["|".join(p)], a0, a1) for p in pairs}; works = {t: span(raw[t], a0, a1) for t in TERMS}
    nbr = {t: set() for t in TERMS}
    for (x, y), n in old.items():
        if n >= EDGE: nbr[x].add(y); nbr[y].add(x)
    rows = []
    for x, y in pairs:
        if old[(x, y)] > HOLE_MAX or works[x] == 0 or works[y] == 0: continue
        common = nbr[x] & nbr[y]
        key = lambda w: -min(old[tuple(sorted((x, w), key=TERMS.index))], old[tuple(sorted((y, w), key=TERMS.index))])
        rows.append(dict(a=x, b=y, old=old[(x, y)], core=(x in CORE) + (y in CORE),
                         hole=sum(1 / math.log(len(nbr[w])) for w in common if len(nbr[w]) > 1),
                         pop=math.log1p(works[x]) + math.log1p(works[y]), bridges=sorted(common, key=key)[:3]))
    return raw, rows


def table(rows, y, out):
    S = {"Hole": np.array([r["hole"] for r in rows]), "популярность": np.array([r["pop"] for r in rows]),
         "случайный выбор": np.random.default_rng(0).random(len(rows))}
    K = max(1, len(rows) // 10); M = int(y.sum())
    out.append("| метод | точность топ-10% | лучше случая | AUC | p против случая |\n|---|---|---|---|---|")
    for nm, s in S.items():
        i = np.argsort(-s, kind="stable")[:K]; k = int(y[i].sum())
        out.append(f"| {nm} | {y[i].mean():.1%} ({k}/{K}) | {y[i].mean() / max(y.mean(), 1e-9):.2f}× | {auc(s, y):.3f} | {hyper_p(k, K, M, len(rows)):.1e} |")
    r = np.random.default_rng(1); d = []
    for _ in range(1000):
        i = r.integers(0, len(rows), len(rows)); d.append(auc(S["Hole"][i], y[i]) - auc(S["популярность"][i], y[i]))
    k1 = int(y[np.argsort(-S["Hole"], kind="stable")[:K]].sum()); p1 = hyper_p(k1, K, M, len(rows)); lo, hi = np.percentile(d, [2.5, 97.5])
    out.append(f"\nH1 Hole лучше случая: p = {p1:.1e} → {'ПОДТВЕРЖДЕНО' if p1 < 0.01 else 'НЕ ПОДТВЕРЖДЕНО'}")
    out.append(f"H2 Hole лучше популярности: {auc(S['Hole'], y) - auc(S['популярность'], y):+.3f} AUC (интервал {lo:+.3f} … {hi:+.3f}) → "
               f"{'ПОДТВЕРЖДЕНО' if lo > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")


def backtest():
    raw, rows = score(*PAST); rows.sort(key=lambda r: -r["hole"]); K = max(1, len(rows) // 10)
    y = np.array([span(raw[f"{r['a']}|{r['b']}"], *FUT) >= EVENT_BT for r in rows], float)
    out = ["# Hole вокруг гипотезы Римана: проверка на прошлом (2000–2014 → 2017–2024)\n",
           f"Печать правил: {sha(jload(P('prereg.json')))}",
           f"Дыр до 2015: {len(rows)}; начали изучаться вместе в 2017–2024 (≥ {EVENT_BT} статей): {int(y.sum())} ({y.mean():.1%})\n"]
    table(rows, y, out)
    out.append("\nСбывшиеся из топ-10% Hole:")
    for r in sorted([r for r, v in zip(rows[:K], y[:K]) if v], key=lambda r: -span(raw[f"{r['a']}|{r['b']}"], *FUT))[:15]:
        out.append(f"- {r['a']} + {r['b']}: {r['old']} → {span(raw[r['a'] + '|' + r['b']], *FUT)} статей (через: {', '.join(r['bridges'])})")
    open(os.path.join(R, "results", "riemann_backtest.md"), "w").write("\n".join(out) + "\n"); print("\n".join(out))


def forecast():
    raw, rows = score(2010, 2024); rows.sort(key=lambda r: (-r["hole"], r["a"], r["b"])); K = max(1, len(rows) // 10)
    plan = {"дата": time.strftime("%Y-%m-%d"), "данные": "2010-2024; 2025-2026 ещё не скачаны",
            "событие": f">= {EVENT_NEW} совместных статей за 2025-2026", "прогноз_топ10": [r["a"] + "|" + r["b"] for r in rows[:K]]}
    jsave(plan, P("forecast.json")); jsave(rows, P("forecast_rows.json.gz"))
    print(f"[forecast] дыр: {len(rows)}; топ-10%: {K}. ПЕЧАТЬ ПРОГНОЗА: {sha(plan)}")


def check():
    rows = jload(P("forecast_rows.json.gz")); path = P("recent.json.gz")
    if not os.path.exists(path):
        def work(r):
            d = get(q(r["a"], r["b"])); return r["a"] + "|" + r["b"], sum(g["count"] for g in d["group_by"] if int(g["key"]) in (2025, 2026))
        with ThreadPoolExecutor(8) as ex: jsave(dict(ex.map(work, rows)), path)
    rec = jload(path); K = max(1, len(rows) // 10)
    y = np.array([rec[r["a"] + "|" + r["b"]] >= EVENT_NEW for r in rows], float)
    out = ["# Hole вокруг гипотезы Римана: свежий прогноз 2010–2024 → 2025–2026\n",
           f"Печать прогноза: {sha(jload(P('forecast.json')))}",
           f"Дыр: {len(rows)}; начали изучаться вместе в 2025–2026 (≥ {EVENT_NEW} статей): {int(y.sum())} ({y.mean():.1%})\n"]
    table(rows, y, out)
    out.append("\n## Уже начали сбываться (топ-10% Hole)\n")
    for r in sorted([r for r in rows[:K] if rec[r['a'] + '|' + r['b']] >= EVENT_NEW], key=lambda r: -rec[r["a"] + "|" + r["b"]])[:15]:
        out.append(f"- {r['a']} + {r['b']}: до 2024 — {r['old']}, 2025–26 — {rec[r['a'] + '|' + r['b']]} (через: {', '.join(r['bridges'])})")
    nxt = [r for r in rows if r["core"] >= 1 and rec[r["a"] + "|" + r["b"]] < EVENT_NEW][:30]
    plan = {"вопрос": "Какие мосты к гипотезе Римана появятся в 2027–2028?", "отбор": jload(P("prereg.json"))["список_2027"],
            "событие": f">= {EVENT_2027} совместных статей за 2027-2028", "контроль": "остальные дыры с участием ядра без события в 2025-2026",
            "список": [{"пара": f"{r['a']} + {r['b']}", "hole": round(r["hole"], 3), "через": r["bridges"], "статей_2025_2026": rec[r['a'] + '|' + r['b']]} for r in nxt],
            "контроль_пары": [r["a"] + "|" + r["b"] for r in rows if r["core"] >= 1 and rec[r["a"] + "|" + r["b"]] < EVENT_NEW and r not in nxt]}
    jsave(plan, P("bridges_2027.json"))
    out.append(f"\n## Запечатанный список мостов на 2027–2028 (печать {sha(plan)})\n")
    out.append("Пары «ядро гипотезы Римана + другое понятие», которые почти не встречались до 2026 года, но у которых много общих соседей.\n")
    for i, r in enumerate(nxt, 1):
        out.append(f"{i}. **{r['a']} + {r['b']}** — через: {', '.join(r['bridges']) or '—'} (2025–26: {rec[r['a'] + '|' + r['b']]})")
    open(os.path.join(R, "results", "riemann_forecast_check.md"), "w").write("\n".join(out) + "\n"); print("\n".join(out))


# --- после проверки 2025–2026 (7 дек 2026): волна текстов в хранилищах без рецензии ---------------------------
# Zenodo, viXra, SSRN, Hexagon, Preprints.org, Figshare, OSF Preprints, PhilPapers, Qeios, Open Science Framework, Authorea
EXCL = ["S4306400562", "S2883122597", "S4210172589", "S7407155681", "S6309402219", "S4377196282", "S4306401127",
        "S4306402130", "S4210177074", "S7407050956", "S4363604296"]
NOREV = "".join(f",primary_location.source.id:!{s}" for s in EXCL)


def wave():
    out = ["# Волна «гипотезы Римана» в хранилищах без рецензии\n",
           "Статьи с фразой «riemann hypothesis» в названии или аннотации (OpenAlex), по годам:\n",
           "| год | всего | без хранилищ без рецензии | Zenodo |\n|---|---|---|---|"]
    base = f"{API}/works?filter=title_and_abstract.search:" + urllib.parse.quote('"riemann hypothesis"')
    for yr in range(2015, 2027):
        n = lambda extra: get(f"{base},publication_year:{yr}{extra}&per_page=1&select=id")["meta"]["count"]
        out.append(f"| {yr} | {n('')} | {n(NOREV)} | {n(',primary_location.source.id:S4306400562')} |")
    open(os.path.join(R, "results", "riemann_wave.md"), "w").write("\n".join(out) + "\n"); print("\n".join(out))


def clean():
    """Разведка (придумана ПОСЛЕ того, как увидел исход): та же проверка 2025–2026 без хранилищ без рецензии."""
    rows = jload(P("forecast_rows.json.gz")); path = P("recent_clean.json.gz")
    if not os.path.exists(path):
        def work(r):
            d = get(q(r["a"], r["b"]).replace("publication_year:2000-2026", "publication_year:2025-2026" + NOREV))
            return r["a"] + "|" + r["b"], sum(g["count"] for g in d["group_by"])
        with ThreadPoolExecutor(8) as ex: jsave(dict(ex.map(work, rows)), path)
    rec = jload(path); K = max(1, len(rows) // 10)
    y = np.array([rec[r["a"] + "|" + r["b"]] >= EVENT_NEW for r in rows], float)
    out = ["# Разведка: свежий прогноз без хранилищ без рецензии (придумано после исхода — не проверка)\n",
           f"Исключены источники: {', '.join(EXCL)}",
           f"Дыр: {len(rows)}; событие (≥ {EVENT_NEW} статей 2025–2026 в журналах, arXiv, HAL и т. п.): {int(y.sum())} ({y.mean():.1%})\n"]
    table(rows, y, out)
    out.append("\n## Сбывшиеся из топ-10% Hole (без хранилищ без рецензии)\n")
    for r in sorted([r for r in rows[:K] if rec[r['a'] + '|' + r['b']] >= EVENT_NEW], key=lambda r: -rec[r["a"] + "|" + r["b"]])[:20]:
        out.append(f"- {r['a']} + {r['b']}: до 2024 — {r['old']}, 2025–26 — {rec[r['a'] + '|' + r['b']]} (через: {', '.join(r['bridges'])})")
    open(os.path.join(R, "results", "riemann_clean.md"), "w").write("\n".join(out) + "\n"); print("\n".join(out))


def addendum():
    """Поправка к правилам проверки 2027–2028, принятая до появления данных 2027 года."""
    a = {"дата": time.strftime("%Y-%m-%d"), "к_списку": sha(jload(P("bridges_2027.json"))),
         "почему": "в 2025–2026 большинство совместных упоминаний ядра гипотезы Римана — тексты в Zenodo и других хранилищах без рецензии",
         "главное_событие": f">= {EVENT_2027} совместных статей за 2027-2028 БЕЗ источников {EXCL}",
         "дополнительно": "то же со всеми источниками (как в исходных правилах) — отчитываться обоими числами"}
    jsave(a, P("addendum_2027.json")); print(f"[addendum] ПЕЧАТЬ: {sha(a)}")


def check2029():
    """Проверка запечатанного списка мостов на 2027–2028 (запускать не раньше 2029-03-01)."""
    plan = jload(P("bridges_2027.json")); a = jload(P("addendum_2027.json"))
    assert a["к_списку"] == sha(plan), "список изменён после поправки"
    lst = [x["пара"].split(" + ") for x in plan["список"]]; ctl = [x.split("|") for x in plan["контроль_пары"]]
    def cnt(pair, extra):
        d = get(q(*pair).replace("publication_year:2000-2026", "publication_year:2027-2028" + extra))
        return sum(g["count"] for g in d["group_by"])
    out = ["# Мосты к гипотезе Римана: проверка 2027–2028\n", f"Печать списка: {sha(plan)}; поправка: {sha(a)}\n"]
    for nm, extra in (("главное (без хранилищ без рецензии)", NOREV), ("все источники", "")):
        with ThreadPoolExecutor(8) as ex:
            yl = list(ex.map(lambda pr: cnt(pr, extra) >= EVENT_2027, lst)); yc = list(ex.map(lambda pr: cnt(pr, extra) >= EVENT_2027, ctl))
        k, K, M, N = sum(yl), len(yl), sum(yl) + sum(yc), len(yl) + len(yc)
        out.append(f"- {nm}: список {k}/{K} = {k / K:.1%}, контроль {sum(yc)}/{len(yc)} = {sum(yc) / max(1, len(yc)):.1%}, "
                   f"p (гипергеометрический) = {hyper_p(k, K, M, N):.2g}")
    open(os.path.join(R, "results", "riemann_2029.md"), "w").write("\n".join(out) + "\n"); print("\n".join(out))


if __name__ == "__main__":
    {"prereg": prereg, "fetch": fetch, "backtest": backtest, "forecast": forecast, "check": check,
     "wave": wave, "clean": clean, "addendum": addendum, "check2029": check2029}[sys.argv[1]]()
