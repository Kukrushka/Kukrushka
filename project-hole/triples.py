#!/usr/bin/env python3
"""Тест «3 измерения»: пустые треугольники в медицине (300 понятий).

Треугольник A, B, C: все три пары уже изучены (>= 5 совместных статей за 2000-2014),
а все три вместе почти нет (<= 2 статей за 2000-2014). Заполнится ли он в 2017-2024 (>= 5 статей)?

  python3 triples.py prereg    выбрать 8000 треугольников (зерно 2031), посчитать оценки, запечатать
  python3 triples.py fetch     скачать статьи с тремя понятиями вместе, 2000-2024 по годам
  python3 triples.py analyze   проверить гипотезы
"""
import itertools, math, os, random, sys, time
from concurrent.futures import ThreadPoolExecutor
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import API, get, jload, jsave, sha, span, auc, hyper_p

HERE = os.path.dirname(os.path.abspath(__file__)); D = os.path.join(HERE, "data", "triples"); R = os.path.join(HERE, "results")
os.makedirs(D, exist_ok=True)
N_SAMPLE, EDGE, HOLE, EVENT = 8000, 5, 2, 5
out = []
def say(s=""): print(s, flush=True); out.append(s)


def graph():
    pre = jload(os.path.join(HERE, "data", "prereg_300.json"))
    names = {l.split(" ", 1)[0]: l.split(" ", 1)[1] for l in pre["понятия"]}; C = sorted(names)
    d = jload(os.path.join(HERE, "data", "pairs_300.json.gz"))
    pc = lambda a, b: span(d[f"{a}|{b}"] if f"{a}|{b}" in d else d[f"{b}|{a}"], 2000, 2014)
    W = {(a, b): pc(a, b) for a, b in itertools.combinations(C, 2)}
    adj = {c: set() for c in C}
    for (a, b), n in W.items():
        if n >= EDGE: adj[a].add(b); adj[b].add(a)
    single = {c: span(d[c], 2000, 2014) for c in C}
    return names, C, W, adj, single


def prereg():
    names, C, W, adj, single = graph()
    tri = [(a, b, c) for a, b, c in itertools.combinations(C, 3) if b in adj[a] and c in adj[a] and c in adj[b]]
    rnd = random.Random(2031); S = sorted(rnd.sample(tri, N_SAMPLE))
    w = lambda x, y: W[(x, y)] if (x, y) in W else W[(y, x)]
    rows = []
    for a, b, c in S:
        common = adj[a] & adj[b] & adj[c]
        rows.append({"a": a, "b": b, "c": c, "names": [names[a], names[b], names[c]],
                     "hole3": sum(1 / math.log(len(adj[z])) for z in common),
                     "pairs": (w(a, b) * w(a, c) * w(b, c)) ** (1 / 3),
                     "pop": (single[a] * single[b] * single[c]) ** (1 / 3)})
    p = {"вопрос": "Предсказывает ли структура сети (3 измерения), какие пустые треугольники понятий медицины заполнятся?",
         "треугольник": f"все три пары >= {EDGE} совместных статей за 2000-2014 (граф из data/pairs_300.json.gz)",
         "дыра": f"три понятия вместе в <= {HOLE} статьях за 2000-2014",
         "событие": f">= {EVENT} статей с тремя понятиями вместе за 2017-2024 (2015-2016 не используются)",
         "выборка": f"{N_SAMPLE} из {len(tri)} треугольников, random.Random(2031).sample, затем sorted",
         "оценки": {"hole3": "Адамик-Адар в 3 измерениях: сумма 1/log(степень D) по D, связанным со всеми тремя",
                    "pairs": "среднее геометрическое трёх парных счётчиков 2000-2014",
                    "pop": "среднее геометрическое числа статей каждого понятия 2000-2014"},
         "H1": "топ-10% дыр по hole3: доля событий выше общей, гипергеометрический p < 0.01",
         "H2_главная": "AUC(hole3) - AUC(pop) > 0, 95% бутстрэп-интервал (2000 повторов, зерно 7) не включает 0",
         "H3": "AUC(pairs) - AUC(pop) > 0, тот же бутстрэп",
         "доп": "AUC(hole3) против AUC(pairs) — без гипотезы",
         "строки": rows}
    jsave(p, os.path.join(D, "prereg.json"))
    say(f"треугольников: {len(tri)}, в выборке: {len(rows)}. ПЕЧАТЬ: {sha(p)}")


def fetch():
    p = jload(os.path.join(D, "prereg.json")); path = os.path.join(D, "counts.json.gz")
    res = jload(path) if os.path.exists(path) else {}
    jobs = [(r["a"], r["b"], r["c"]) for r in p["строки"] if f"{r['a']}|{r['b']}|{r['c']}" not in res]
    def work(t):
        d = get(f"{API}/works?filter=concepts.id:{t[0]},concepts.id:{t[1]},concepts.id:{t[2]},publication_year:2000-2024"
                "&group_by=publication_year&per_page=200")
        return "|".join(t), {g["key"]: g["count"] for g in d["group_by"]}
    t0 = time.time()
    with ThreadPoolExecutor(8) as ex:
        for i, (k, y) in enumerate(ex.map(work, jobs)):
            res[k] = y
            if i % 1000 == 999: jsave(res, path); say(f"[fetch] {i + 1}/{len(jobs)} за {time.time() - t0:.0f} с")
    jsave(res, path); say(f"[fetch] готово: {len(res)} за {time.time() - t0:.0f} с")


def boot(s1, s2, y, n=2000):
    rng = np.random.default_rng(7); diffs = []
    for _ in range(n):
        i = rng.integers(0, len(y), len(y)); yy = y[i]
        if 0 < yy.sum() < len(yy): diffs.append(auc(s1[i], yy) - auc(s2[i], yy))
    return np.percentile(diffs, [2.5, 97.5])


def analyze():
    p = jload(os.path.join(D, "prereg.json")); seal = sha(p); cnt = jload(os.path.join(D, "counts.json.gz"))
    say("# 3 измерения: пустые треугольники в медицине (2000–2014 → 2017–2024)\n")
    say(f"Печать правил: {seal}\n")
    for r in p["строки"]:
        y = cnt[f"{r['a']}|{r['b']}|{r['c']}"]; r["past"] = span(y, 2000, 2014); r["future"] = span(y, 2017, 2024)
    H = [r for r in p["строки"] if r["past"] <= HOLE]
    say(f"Треугольников в выборке: {len(p['строки'])}; из них пустых (≤ {HOLE} статей вместе до 2015): {len(H)}")
    if len(H) < 20: say("Слишком мало пустых треугольников для теста."); return print_out()
    y = np.array([r["future"] >= EVENT for r in H], int); M = int(y.sum()); N = len(H)
    say(f"Заполнились (≥ {EVENT} статей в 2017–2024): {M} из {N} ({100 * M / N:.1f}%)\n")
    if not 0 < M < N: say("Событий нет (или все — события): сравнивать не на чем."); return print_out()
    S = {k: np.array([r[k] for r in H], float) for k in ("hole3", "pairs", "pop")}
    K = max(1, N // 10)
    say("| оценка | AUC | точность в топ-10% | во сколько раз лучше случая |\n|---|---|---|---|")
    for k, lab in (("hole3", "Hole в 3 измерениях"), ("pairs", "сила пар"), ("pop", "популярность")):
        top = np.argsort(-S[k], kind="stable")[:K]; hit = int(y[top].sum())
        say(f"| {lab} | {auc(S[k], y):.3f} | {hit}/{K} | {hit / K / (M / N):.2f} |")
    say("| случай | 0.500 | — | 1.00 |\n")
    top = np.argsort(-S["hole3"], kind="stable")[:K]; hit = int(y[top].sum()); ph = hyper_p(hit, K, M, N)
    say(f"H1 (топ-10% hole3 лучше случая): {hit}/{K}, p = {ph:.2g} → {'ПОДТВЕРЖДЕНО' if ph < 0.01 else 'НЕ ПОДТВЕРЖДЕНО'}")
    lo, hi = boot(S["hole3"], S["pop"], y)
    say(f"H2 (главная, hole3 лучше популярности): разница AUC {auc(S['hole3'], y) - auc(S['pop'], y):+.3f}, "
        f"95% [{lo:+.3f}, {hi:+.3f}] → {'ПОДТВЕРЖДЕНО' if lo > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")
    lo, hi = boot(S["pairs"], S["pop"], y)
    say(f"H3 (сила пар лучше популярности): разница AUC {auc(S['pairs'], y) - auc(S['pop'], y):+.3f}, "
        f"95% [{lo:+.3f}, {hi:+.3f}] → {'ПОДТВЕРЖДЕНО' if lo > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")
    lo, hi = boot(S["hole3"], S["pairs"], y)
    say(f"Доп. (hole3 против силы пар): разница AUC {auc(S['hole3'], y) - auc(S['pairs'], y):+.3f}, 95% [{lo:+.3f}, {hi:+.3f}]\n")
    say("Топ-15 пустых треугольников по hole3 (сколько статей вместе в 2017–2024):")
    for i in np.argsort(-S["hole3"], kind="stable")[:15]:
        r = H[i]; say(f"- {' + '.join(r['names'])}: {r['future']}{' ✓' if y[i] else ''}")
    print_out()


def print_out():
    with open(os.path.join(R, "triples_backtest.md"), "w") as f: f.write("\n".join(out) + "\n")


if __name__ == "__main__":
    {"prereg": prereg, "fetch": fetch, "analyze": analyze}[sys.argv[1]]()
