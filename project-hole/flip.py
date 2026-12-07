#!/usr/bin/env python3
"""Flip: перевёрнутые предположения. Если все изучают «A влияет на B», когда начнут изучать «B влияет на A»?

  python3 flip.py prereg     правила и пары запечатываются до скачивания
  python3 flip.py fetch      статьи с фразами «effect of A on B» и т. п. по годам 2000-2024, в обе стороны
  python3 flip.py backtest   односторонние улицы до 2015 -> перевернулись ли в 2017-2024
  python3 flip.py forecast   односторонние улицы на 2024 год -> печать прогноза
  python3 flip.py check      скачать 2025-2026 и проверить прогноз
Направление определяется по фразам в названиях и аннотациях (OpenAlex), понятия — медицинские 300 из основного теста.
"""
import itertools, json, math, os, re, sys, time, urllib.parse, urllib.request
from concurrent.futures import ThreadPoolExecutor
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import API, jload, jsave, sha, span, auc, hyper_p

HERE = os.path.dirname(os.path.abspath(__file__)); D = os.path.join(HERE, "data", "flip"); R = os.path.join(HERE, "results")
os.makedirs(D, exist_ok=True); out = []
def say(s=""): print(s, flush=True); out.append(s)
H = {"User-Agent": "hole-test/0.1"}


def get(url):
    for k in range(10):
        try:
            return json.load(urllib.request.urlopen(urllib.request.Request(url, headers=H), timeout=120))
        except urllib.error.HTTPError as e:
            if e.code != 429 and k > 3: raise
            time.sleep(float(e.headers.get("Retry-After") or 0) or 2 * (k + 1))
        except Exception:
            time.sleep(2 * (k + 1))
    raise RuntimeError(url)


def phrase(n): return re.sub(r"\s*\(.*?\)", "", n).strip().lower().replace('"', "")
def query(a, b, years):
    t = " OR ".join(f'"{p}"' for p in [f"effect of {a} on {b}", f"effects of {a} on {b}", f"impact of {a} on {b}",
                                         f"influence of {a} on {b}", f"{a}-induced {b}", f"{a} induced {b}", f"role of {a} in {b}"])
    return f"{API}/works?filter=title_and_abstract.search:{urllib.parse.quote(t)},publication_year:{years}&group_by=publication_year&per_page=200"


def prereg():
    raw = jload(os.path.join(HERE, "data/pairs_300.json.gz")); pre = jload(os.path.join(HERE, "data/prereg_300.json"))["понятия"]
    names = {l.split(" ", 1)[0]: l.split(" ", 1)[1] for l in pre}
    pairs = [[a, b] for a, b in itertools.combinations(list(names), 2) if span(raw[a + "|" + b], 2000, 2014) >= 50]
    p = {"вопрос": "Можно ли предсказать, какие односторонние утверждения «A влияет на B» будут перевёрнуты («B влияет на A»)?",
         "пары": "медицинские понятия, >= 50 совместных статей за 2000-2014",
         "направление": "фразы в названии и аннотации: effect(s)/impact/influence of A on B, A-induced B, A induced B, role of A in B",
         "односторонняя_улица": "A→B >= 3 статей и B→A = 0 в окне прошлого",
         "переворот_на_прошлом": "B→A >= 3 статей за 2017-2024 (окно прошлого 2000-2014)",
         "переворот_свежий": "B→A >= 2 статей за 2025-2026 (окно прошлого 2010-2024)",
         "оценка_Flip": "число обходных путей B→C→A (C — любое понятие, обе стрелки >= 1 статьи в окне прошлого)",
         "соперники": ["случайный выбор", "сила прямого направления A→B", "популярность пары (совместные статьи)"],
         "H1": "топ-10% Flip чаще переворачиваются, чем случайные, p < 0.01",
         "H2": "Flip лучше силы прямого направления и лучше популярности по AUC (интервал > 0)",
         "понятия": {c: phrase(n) for c, n in names.items()}, "пары_список": pairs}
    jsave(p, os.path.join(D, "prereg.json")); say(f"пар: {len(pairs)}, запросов: {2 * len(pairs)}. ПЕЧАТЬ: {sha(p)}")


def fetch(years="2000-2024", fname="directed.json.gz", jobs=None):
    p = jload(os.path.join(D, "prereg.json")); nm = p["понятия"]; path = os.path.join(D, fname)
    res = jload(path) if os.path.exists(path) else {}
    if jobs is None: jobs = [(a, b) for a, b in p["пары_список"]] + [(b, a) for a, b in p["пары_список"]]
    jobs = [j for j in jobs if f"{j[0]}>{j[1]}" not in res]
    def work(j):
        d = get(query(nm[j[0]], nm[j[1]], years)); return f"{j[0]}>{j[1]}", {g["key"]: g["count"] for g in d["group_by"]}
    t0 = time.time()
    with ThreadPoolExecutor(4) as ex:
        for i, (k, y) in enumerate(ex.map(work, jobs)):
            res[k] = y
            if i % 1000 == 999: jsave(res, path); say(f"[fetch] {i + 1}/{len(jobs)} за {time.time() - t0:.0f} с")
    jsave(res, path); say(f"[fetch] готово: {len(res)} за {time.time() - t0:.0f} с")


def streets(a0, a1):
    p = jload(os.path.join(D, "prereg.json")); d = jload(os.path.join(D, "directed.json.gz"))
    co = jload(os.path.join(HERE, "data/pairs_300.json.gz"))
    arrow = {k: span(v, a0, a1) for k, v in d.items()}
    succ, pred = {}, {}
    for k, n in arrow.items():
        if n >= 1:
            x, y = k.split(">"); succ.setdefault(x, set()).add(y); pred.setdefault(y, set()).add(x)
    rows = []
    for a, b in p["пары_список"]:
        for x, y in ((a, b), (b, a)):                       # x→y известно, y→x нет
            if arrow[f"{x}>{y}"] >= 3 and arrow[f"{y}>{x}"] == 0:
                paths = len(succ.get(y, set()) & pred.get(x, set()))   # обходные пути y→C→x
                rows.append(dict(a=x, b=y, fwd=arrow[f"{x}>{y}"], flip=paths,
                                 pop=span(co[f"{a}|{b}"], a0, a1)))
    rows.sort(key=lambda r: (-r["flip"], -r["fwd"])); return p["понятия"], d, rows


def table(rows, y):
    S = {"Flip (обходные пути)": np.array([r["flip"] for r in rows], float),
         "сила прямого направления": np.array([r["fwd"] for r in rows], float),
         "популярность пары": np.array([r["pop"] for r in rows], float),
         "случайный выбор": np.random.default_rng(0).random(len(rows))}
    K = max(1, len(rows) // 10); M = int(y.sum())
    if M == 0:
        say("Ни одна улица не перевернулась — таблица методов не имеет смысла."); return
    say("| метод | точность топ-10% | лучше случая | AUC | p против случая |\n|---|---|---|---|---|")
    for nm, s in S.items():
        i = np.argsort(-s, kind="stable")[:K]; k = int(y[i].sum())
        say(f"| {nm} | {y[i].mean():.1%} ({k}/{K}) | {y[i].mean() / y.mean():.2f}× | {auc(s, y):.3f} | {hyper_p(k, K, M, len(rows)):.1e} |")
    if not 0 < M < len(rows):
        say("Событий нет (или все — события): сравнивать методы не на чем."); return
    r = np.random.default_rng(1); f = S["Flip (обходные пути)"]
    for rival in ("сила прямого направления", "популярность пары"):
        d = []
        for _ in range(1000):
            i = r.integers(0, len(rows), len(rows))
            if 0 < y[i].sum() < len(i): d.append(auc(f[i], y[i]) - auc(S[rival][i], y[i]))
        lo, hi = np.percentile(d, [2.5, 97.5])
        say(f"Flip лучше, чем «{rival}»: {auc(f, y) - auc(S[rival], y):+.3f} AUC (интервал {lo:+.3f} … {hi:+.3f})"
            f" → {'ПОДТВЕРЖДЕНО' if lo > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")


def backtest():
    nm, d, rows = streets(2000, 2014); K = max(1, len(rows) // 10)
    say("# Flip: проверка на прошлом (2000–2014 → 2017–2024)\n")
    say(f"ПЕЧАТЬ прогноза: {sha([[r['a'], r['b']] for r in rows[:K]])}")
    y = np.array([span(d[f"{r['b']}>{r['a']}"], 2017, 2024) >= 3 for r in rows], float)
    say(f"Односторонних улиц до 2015: {len(rows)}; перевернулись в 2017–2024: {int(y.sum())} ({y.mean():.1%})\n"); table(rows, y)
    say("\nПеревернулись (из топ-10% Flip):")
    for r in [r for r, v in zip(rows[:K], y[:K]) if v][:15]:
        say(f"- было «{nm[r['a']]} → {nm[r['b']]}» ({r['fwd']} статей), стало и «{nm[r['b']]} → {nm[r['a']]}»:"
            f" {span(d[r['b'] + '>' + r['a']], 2017, 2024)} статей (обходных путей: {r['flip']})")
    open(os.path.join(R, "flip_backtest.md"), "w").write("\n".join(out) + "\n")


def forecast():
    nm, d, rows = streets(2010, 2024); K = max(1, len(rows) // 10)
    plan = {"данные": "2010-2024; 2025-2026 ещё не скачаны", "прогноз_топ10": [r["a"] + ">" + r["b"] for r in rows[:K]]}
    jsave(plan, os.path.join(D, "forecast.json")); jsave(rows, os.path.join(D, "forecast_rows.json.gz"))
    say(f"[forecast] односторонних улиц на 2024 год: {len(rows)}. ПЕЧАТЬ ПРОГНОЗА: {sha(plan)}")


def check():
    rows = jload(os.path.join(D, "forecast_rows.json.gz")); nm = jload(os.path.join(D, "prereg.json"))["понятия"]
    path = os.path.join(D, "recent.json.gz")
    if not os.path.exists(path): fetch("2025-2026", "recent.json.gz", [(r["b"], r["a"]) for r in rows])
    rec = jload(path); K = max(1, len(rows) // 10)
    n = lambda r: sum(rec[f"{r['b']}>{r['a']}"].values())
    y = np.array([n(r) >= 2 for r in rows], float)
    say("# Flip: проверка свежего прогноза на 2025–2026\n")
    say(f"Печать прогноза: {sha(jload(os.path.join(D, 'forecast.json')))}")
    say(f"Односторонних улиц на 2024 год: {len(rows)}; начали переворачиваться: {int(y.sum())} ({y.mean():.1%})\n"); table(rows, y)
    for title, ok in (("✅ Уже переворачиваются", True), ("🔓 Ещё не перевёрнуты — гипотезы «а если наоборот?»", False)):
        say(f"\n{title}:")
        for r in [r for r in rows[:K] if (n(r) >= 2) == ok][:20]:
            say(f"- известно «{nm[r['a']]} → {nm[r['b']]}» ({r['fwd']} статей); обратное «{nm[r['b']]} → {nm[r['a']]}»:"
                f" 2025–26 = {n(r)} (обходных путей: {r['flip']})")
    open(os.path.join(R, "flip_forecast_check.md"), "w").write("\n".join(out) + "\n")


if __name__ == "__main__":
    os.chdir(HERE); globals()[sys.argv[1]]()
