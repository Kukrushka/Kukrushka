#!/usr/bin/env python3
"""Пустые фигуры в k измерениях (медицина, 300 понятий): треугольники (k=3), четвёрки (k=4).

Фигура: k понятий, все пары которых изучены (>= 5 совместных статей в окне прошлого),
а все k вместе почти нет (<= 2 статей). Заполнится ли она (>= EVENT статей в окне будущего)?

Шаги (каждый следующий — после коммита предыдущего, чтобы не подсмотреть исход):
  python3 kdim.py prereg TAG   выборка фигур и оценки из парных данных, правила -> печать
  python3 kdim.py past TAG     скачать статьи с k понятиями вместе, только окно прошлого
  python3 kdim.py seal TAG     отобрать пустые фигуры, ранжировать -> печать прогноза
  python3 kdim.py future TAG   скачать окно будущего (только для пустых фигур)
  python3 kdim.py check TAG    проверить гипотезы
TAG: f3 — свежий прогноз треугольников 2010-2024 -> 2025-2026; b4 — четвёрки на прошлом 2000-2014 -> 2017-2024.
"""
import itertools, math, os, random, sys, time
from concurrent.futures import ThreadPoolExecutor
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import API, get, jload, jsave, sha, span, auc, hyper_p

HERE = os.path.dirname(os.path.abspath(__file__)); D = os.path.join(HERE, "data", "kdim"); R = os.path.join(HERE, "results")
os.makedirs(D, exist_ok=True)
EDGE, HOLE = 5, 2
CONF = {"f3": dict(k=3, past=(2010, 2024), fut=(2025, 2026), event=3, seed=2032, n=8000,
                   title="Свежий прогноз: пустые треугольники 2010–2024 → 2025–2026"),
        "b4": dict(k=4, past=(2000, 2014), fut=(2017, 2024), event=3, seed=2033, n=10000,
                   title="4 измерения: пустые четвёрки 2000–2014 → 2017–2024"),
        "b5": dict(k=5, past=(2000, 2014), fut=(2017, 2024), event=2, seed=2034, n=20000,
                   title="5 измерений: пустые пятёрки 2000–2014 → 2017–2024"),
        "m3": dict(k=3, past=(2000, 2014), fut=(2017, 2024), event=5, seed=2035, n=8000, field="materials",
                   title="Материалы: пустые треугольники 2000–2014 → 2017–2024"),
        "a3": dict(k=3, past=(2000, 2014), fut=(2017, 2024), event=5, seed=2036, n=8000, field="ai",
                   title="ИИ: пустые треугольники 2000–2014 → 2017–2024")}
FIELD = {"medicine": ("data/prereg_300.json", "data/pairs_300.json.gz"),
         "materials": ("data/materials/prereg.json", "data/materials/pairs.json.gz"),
         "ai": ("data/ai/prereg.json", "data/ai/pairs.json.gz")}
LAB = {"holek": "Hole в k измерениях (общие соседи)", "pairs": "сила пар", "pop": "популярность"}
out = []
def say(s=""): print(s, flush=True); out.append(s)
P = lambda tag, name: os.path.join(D, f"{tag}_{name}")
key = lambda r: "|".join(r["ids"])


def graph(y0, y1, field="medicine"):
    pre = jload(os.path.join(HERE, FIELD[field][0]))
    names = {l.split(" ", 1)[0]: l.split(" ", 1)[1] for l in pre["понятия"]}; C = sorted(names)
    d = jload(os.path.join(HERE, FIELD[field][1]))
    pc = lambda a, b: span(d.get(f"{a}|{b}", d.get(f"{b}|{a}", {})), y0, y1)
    W = {(a, b): pc(a, b) for a, b in itertools.combinations(C, 2)}
    adj = {c: set() for c in C}
    for (a, b), n in W.items():
        if n >= EDGE: adj[a].add(b); adj[b].add(a)
    return names, C, W, adj, {c: span(d[c], y0, y1) for c in C}


def cliques(C, adj, k):
    idx = {c: i for i, c in enumerate(C)}
    def grow(cl, cand):
        if len(cl) == k: yield tuple(cl); return
        for z in sorted(cand, key=idx.get):
            yield from grow(cl + [z], {w for w in cand & adj[z] if idx[w] > idx[z]})
    for c in C: yield from grow([c], {w for w in adj[c] if idx[w] > idx[c]})


def prereg(tag):
    cf = CONF[tag]; k = cf["k"]; names, C, W, adj, single = graph(*cf["past"], cf.get("field", "medicine"))
    rnd = random.Random(cf["seed"]); res, total = [], 0
    for t in cliques(C, adj, k):  # выборка резервуаром (алгоритм R)
        if total < cf["n"]: res.append(t)
        else:
            j = rnd.randrange(total + 1)
            if j < cf["n"]: res[j] = t
        total += 1
    w = lambda x, y: W[(x, y)] if (x, y) in W else W[(y, x)]
    rows = []
    for t in sorted(res):
        common = set.intersection(*(adj[z] for z in t))
        rows.append({"ids": list(t), "names": [names[z] for z in t],
                     "holek": sum(1 / math.log(len(adj[z])) for z in common),
                     "pairs": math.exp(np.mean([math.log(w(x, y)) for x, y in itertools.combinations(t, 2)])),
                     "pop": math.exp(np.mean([math.log(single[z]) for z in t]))})
    p = {"вопрос": cf["title"], "k": k, "прошлое": f"{cf['past'][0]}-{cf['past'][1]}", "будущее": f"{cf['fut'][0]}-{cf['fut'][1]}",
         "область": cf.get("field", "medicine"),
         "фигура": f"все пары из {k} понятий >= {EDGE} совместных статей в прошлом ({FIELD[cf.get('field', 'medicine')][1]})",
         "дыра": f"все {k} понятий вместе в <= {HOLE} статьях в прошлом",
         "событие": f">= {cf['event']} статей со всеми {k} понятиями вместе в будущем",
         "выборка": f"{len(rows)} из {total} фигур, резервуар random.Random({cf['seed']}) по порядку перебора, затем sorted",
         "оценки": {"holek": "сумма 1/log(степень z) по z, связанным со всеми k понятиями",
                    "pairs": "среднее геометрическое всех парных счётчиков в прошлом",
                    "pop": "среднее геометрическое числа статей каждого понятия в прошлом"},
         "H1": "топ-10% пустых фигур по pairs: доля событий выше общей, гипергеометрический p < 0.01",
         "H2_главная": "AUC(pairs) - AUC(pop) > 0, 95% бутстрэп-интервал (2000 повторов, зерно 7) не включает 0",
         "H3": "AUC(holek) - AUC(pop) > 0, тот же бутстрэп",
         "доп": "AUC(holek) против AUC(pairs) — без гипотезы",
         "строки": rows}
    jsave(p, P(tag, "prereg.json")); say(f"[{tag}] фигур: {total}, в выборке: {len(rows)}. ПЕЧАТЬ ПРАВИЛ: {sha(p)}")


def fetch(tag, rows, y0, y1, name):
    path = P(tag, name); res = jload(path) if os.path.exists(path) else {}
    jobs = [r["ids"] for r in rows if key(r) not in res]
    def work(ids):
        f = ",".join(f"concepts.id:{z}" for z in ids)
        d = get(f"{API}/works?filter={f},publication_year:{y0}-{y1}&group_by=publication_year&per_page=200")
        return "|".join(ids), {g["key"]: g["count"] for g in d["group_by"]}
    t0 = time.time()
    with ThreadPoolExecutor(8) as ex:
        for i, (kk, y) in enumerate(ex.map(work, jobs)):
            res[kk] = y
            if i % 2000 == 1999: jsave(res, path); say(f"[{tag}] {i + 1}/{len(jobs)} за {time.time() - t0:.0f} с")
    jsave(res, path); say(f"[{tag}] скачано {name}: {len(res)} за {time.time() - t0:.0f} с")


def past(tag):
    cf = CONF[tag]; fetch(tag, jload(P(tag, "prereg.json"))["строки"], *cf["past"], "past.json.gz")


def seal(tag):
    cf = CONF[tag]; p = jload(P(tag, "prereg.json")); c = jload(P(tag, "past.json.gz"))
    H = [r for r in p["строки"] if span(c[key(r)], *cf["past"]) <= HOLE]
    H.sort(key=lambda r: -r["pairs"]); K = max(1, len(H) // 10)
    f = {"печать_правил": sha(p), "пустых": len(H), "топ10_по_силе_пар": [r["names"] for r in H[:K]],
         "все_пустые": [r["ids"] for r in H]}
    jsave(f, P(tag, "forecast.json"))
    say(f"[{tag}] пустых фигур: {len(H)}, в прогнозе (топ-10%): {K}. ПЕЧАТЬ ПРОГНОЗА: {sha(f)}")
    for n in f["топ10_по_силе_пар"][:10]: say("  - " + " + ".join(n))


def future(tag):
    cf = CONF[tag]; p = jload(P(tag, "prereg.json")); f = jload(P(tag, "forecast.json"))
    hs = {"|".join(i) for i in f["все_пустые"]}
    fetch(tag, [r for r in p["строки"] if key(r) in hs], *cf["fut"], "future.json.gz")


def boot(s1, s2, y, n=2000):
    rng = np.random.default_rng(7); diffs = []
    for _ in range(n):
        i = rng.integers(0, len(y), len(y)); yy = y[i]
        if 0 < yy.sum() < len(yy): diffs.append(auc(s1[i], yy) - auc(s2[i], yy))
    return np.percentile(diffs, [2.5, 97.5])


def check(tag):
    cf = CONF[tag]; p = jload(P(tag, "prereg.json")); f = jload(P(tag, "forecast.json")); fu = jload(P(tag, "future.json.gz"))
    say(f"# {cf['title']}\n")
    say(f"Печать правил: {sha(p)} (в прогнозе: {f['печать_правил']})  \nПечать прогноза: {sha(f)}\n")
    hs = {"|".join(i) for i in f["все_пустые"]}; H = [r for r in p["строки"] if key(r) in hs]
    for r in H: r["future"] = span(fu[key(r)], *cf["fut"])
    y = np.array([r["future"] >= cf["event"] for r in H], int); M = int(y.sum()); N = len(H)
    say(f"Фигур в выборке: {len(p['строки'])}; пустых: {N}; заполнились (≥ {cf['event']} статей в {p['будущее']}): {M} ({100 * M / N:.1f}%)\n")
    if not 0 < M < N: say("Событий нет (или все — события): сравнивать не на чем."); return write(tag)
    S = {k: np.array([r[k] for r in H], float) for k in LAB}; K = max(1, N // 10)
    say("| оценка | AUC | попаданий в топ-10% | во сколько раз лучше случая |\n|---|---|---|---|")
    for k in ("pairs", "holek", "pop"):
        top = np.argsort(-S[k], kind="stable")[:K]; hit = int(y[top].sum())
        say(f"| {LAB[k]} | {auc(S[k], y):.3f} | {hit}/{K} | {hit / K / (M / N):.2f} |")
    say("| случай | 0.500 | — | 1.00 |\n")
    top = np.argsort(-S["pairs"], kind="stable")[:K]; hit = int(y[top].sum()); ph = hyper_p(hit, K, M, N)
    say(f"H1 (топ-10% по силе пар лучше случая): {hit}/{K}, p = {ph:.2g} → {'ПОДТВЕРЖДЕНО' if ph < 0.01 else 'НЕ ПОДТВЕРЖДЕНО'}")
    for h, a, b in (("H2 (главная, сила пар лучше популярности)", "pairs", "pop"), ("H3 (Hole лучше популярности)", "holek", "pop")):
        lo, hi = boot(S[a], S[b], y)
        say(f"{h}: разница AUC {auc(S[a], y) - auc(S[b], y):+.3f}, 95% [{lo:+.3f}, {hi:+.3f}] → {'ПОДТВЕРЖДЕНО' if lo > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")
    lo, hi = boot(S["holek"], S["pairs"], y)
    say(f"Доп. (Hole против силы пар): разница AUC {auc(S['holek'], y) - auc(S['pairs'], y):+.3f}, 95% [{lo:+.3f}, {hi:+.3f}]\n")
    say(f"Топ-15 прогноза по силе пар (статей вместе в {p['будущее']}):")
    for i in np.argsort(-S["pairs"], kind="stable")[:15]:
        r = H[i]; say(f"- {' + '.join(r['names'])}: {r['future']}{' ✓' if y[i] else ''}")
    write(tag)


def write(tag):
    with open(os.path.join(R, f"kdim_{tag}.md"), "w") as fh: fh.write("\n".join(out) + "\n")


def nxt(field="medicine", batch=2000, cap=30000, keep=100):
    """Список на 2027–2028: треугольники графа 2010–2024 по убыванию силы пар; проверяем пачками,
    пока не наберём `keep` всё ещё пустых (<= HOLE статей вместе за 2010–2026), но не больше `cap` проверок."""
    names, C, W, adj, single = graph(2010, 2024, field)
    w = lambda x, y: W[(x, y)] if (x, y) in W else W[(y, x)]
    tri = [(math.exp(np.mean([math.log(w(x, y)) for x, y in itertools.combinations(t, 2)])), t) for t in cliques(C, adj, 3)]
    tri.sort(key=lambda z: (-z[0], z[1])); tag = f"next_{field}"; empty = []; checked = 0
    while len(empty) < keep and checked < min(cap, len(tri)):
        rows = [{"ids": list(t), "names": [names[z] for z in t], "pairs": s, "ранг": checked + i + 1}
                for i, (s, t) in enumerate(tri[checked:checked + batch])]
        fetch(tag, rows, 2010, 2026, "check.json.gz"); c = jload(P(tag, "check.json.gz")); checked += len(rows)
        for r in rows:
            r["вместе_2010_2026"] = span(c[key(r)], 2010, 2026)
            if r["вместе_2010_2026"] <= HOLE and len(empty) < keep: empty.append(r)
        say(f"[{tag}] проверено {checked}, пустых {len(empty)}")
    f = {"вопрос": "Какие пустые треугольники заполнятся в 2027–2028?", "область": field,
         "отбор": f"все треугольники графа 2010–2024 (рёбра >= {EDGE}) по убыванию силы пар; первые {keep}, у которых <= {HOLE} статей вместе за 2010–2026 (проверено {checked})",
         "событие": ">= 3 статей со всеми тремя понятиями вместе за 2027–2028",
         "проверка": "в 2029 году: доля событий в списке против случайных пустых треугольников того же графа",
         "список": empty}
    jsave(f, P(tag, "forecast.json")); out.clear()
    say(f"# Список на 2027–2028 ({field}): пустые треугольники с самыми сильными сторонами\n")
    say(f"Треугольников в графе: {len(tri)}; проверено сильнейших: {checked}; в списке: {len(empty)}  \nПЕЧАТЬ: {sha(f)}\n")
    for i, r in enumerate(empty, 1): say(f"{i}. {' + '.join(r['names'])} (ранг силы {r['ранг']})")
    with open(os.path.join(R, f"next_2027_{field}.md"), "w") as fh: fh.write("\n".join(out) + "\n")

def nxt_control(field="medicine", n=3000, seed=2029):
    """Контроль для списка 2027–2028 (запечатан 7 дек 2026, до исхода): случайные треугольники того же графа
    (random.Random(2029).sample, без треугольников из списка), у которых <= HOLE статей вместе за 2010–2026."""
    names, C, W, adj, single = graph(2010, 2024, field)
    tag = f"next_{field}"; f = jload(P(tag, "forecast.json")); used = {tuple(r["ids"]) for r in f["список"]}
    tri = sorted(t for t in cliques(C, adj, 3) if t not in used)
    S = sorted(random.Random(seed).sample(tri, min(n, len(tri))))
    rows = [{"ids": list(t), "names": [names[z] for z in t]} for t in S]
    fetch(tag, rows, 2010, 2026, "control_check.json.gz"); c = jload(P(tag, "control_check.json.gz"))
    ctrl = [r for r in rows if span(c[key(r)], 2010, 2026) <= HOLE]
    g = {"к_прогнозу": sha(f), "отбор": f"random.Random({seed}).sample({n}) из {len(tri)} треугольников графа 2010–2024 вне списка; оставлены пустые (<= {HOLE} статей вместе за 2010–2026)",
         "событие": f["событие"], "контроль": ctrl}
    jsave(g, P(tag, "control.json"))
    print(f"[{tag}] контроль: {len(ctrl)} пустых из {len(rows)}; ПЕЧАТЬ {sha(g)}")


if __name__ == "__main__":
    if sys.argv[1] == "next": nxt(*sys.argv[2:3]); sys.exit()
    if sys.argv[1] == "next_control": nxt_control(*sys.argv[2:3]); sys.exit()
    {"prereg": prereg, "past": past, "seal": seal, "future": future, "check": check}[sys.argv[1]](sys.argv[2])
