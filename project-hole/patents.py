#!/usr/bin/env python3
"""Патенты: идут ли патенты США за «дырами», которые нашёл Hole?

  python3 patents.py prereg    выбрать 100 пар и запечатать правила и запросы (до скачивания)
  python3 patents.py analyze   посчитать результат по data/patents/counts.json
Число патентов берётся из Patent Public Search (USPTO) через каталог Firecrawl (uspto-gov/patent_search),
поле total_results, база USPAT (выданные патенты). Запросы выполняются вне скрипта, ответы пишутся в counts.json.
"""
import json, math, os, random, re, sys
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hole import jload, jsave, sha, span, auc
import cross

HERE = os.path.dirname(os.path.abspath(__file__)); D = os.path.join(HERE, "data", "patents"); R = os.path.join(HERE, "results")
out = []
def say(s=""): print(s, flush=True); out.append(s)
def term(n): return re.sub(r"\s*\(.*?\)", "", n).strip().lower().replace('"', "")
def ok(n): t = term(n); return 1 <= len(t.split()) <= 3 and len(t) >= 4
def q(a, b, when):
    d = '@PD<="20141231"' if when == "до2015" else '@PD>="20170101"<="20241231"'
    return f'("{a}" AND "{b}") AND {d}'


def prereg():
    names, xr, rows = cross.graph(2000, 2014); K = len(rows) // 10
    for i, r in enumerate(rows): r["top"] = i < K
    good = [r for r in rows if ok(names[r["a"]]) and ok(names[r["b"]])
            and {term(names[r["a"]]), term(names[r["b"]])} != {"neural network", "lithium battery"}]
    rnd = random.Random(2029)
    H = rnd.sample([r for r in good if r["top"]], 50)
    hs = {(r["a"], r["b"]) for r in H}
    Rn = rnd.sample([r for r in good if (r["a"], r["b"]) not in hs], 50)
    pairs = []
    for g, grp in (("Hole", H), ("случайные", Rn)):
        for r in grp:
            a, b = term(names[r["a"]]), term(names[r["b"]])
            pairs.append(dict(group=g, a=r["a"], b=r["b"], ta=a, tb=b, field=r["field"], hole=r["hole"], pop=r["pop"],
                              top=r["top"], q_before=q(a, b, "до2015"), q_after=q(a, b, "после")))
    p = {"вопрос": "Получают ли дыры ИИ × другие области, выбранные Hole по данным 2000-2014, больше патентов США в 2017-2024, чем случайные дыры?",
         "источник": "USPTO Patent Public Search, база USPAT, total_results (семейства патентов); поиск по всему тексту",
         "группы": "Hole: 50 случайных из топ-10% Hole; случайные: 50 случайных из всех остальных дыр (зерно 2029)",
         "фильтр": "оба названия 1-3 слова (иначе патентный поиск по фразе бессмыслен), одинаково для обеих групп",
         "H1": "доля пар с >= 5 патентами за 2017-2024 у Hole больше, чем у случайных (точный тест Фишера, одна сторона, p < 0.05)",
         "H2": "рост: патенты 2017-2024 / (патенты до 2015 + 1) у Hole больше (Манн-Уитни, p < 0.05)",
         "H3": "пары, ставшие темой статей (>= 10 статей 2017-2024), имеют больше патентов 2017-2024 (Манн-Уитни, p < 0.05)",
         "доп": "AUC оценки Hole против популярности понятий в предсказании >= 5 патентов (без порога, только описание)",
         "пары": pairs}
    jsave(p, os.path.join(D, "prereg.json")); say(f"пар: {len(pairs)}, запросов: {2 * len(pairs)}. ПЕЧАТЬ: {sha(p)}")


def mw_p(x, y):                         # односторонний Манн-Уитни x > y, нормальное приближение с поправкой на связи
    z = np.concatenate([x, y]); rk = np.argsort(np.argsort(z, kind="stable"), kind="stable") + 1.0
    for v in np.unique(z): rk[z == v] = rk[z == v].mean()
    n1, n2 = len(x), len(y); U = rk[:n1].sum() - n1 * (n1 + 1) / 2
    _, c = np.unique(z, return_counts=True); N = n1 + n2
    s = math.sqrt(n1 * n2 / 12 * ((N + 1) - (c ** 3 - c).sum() / (N * (N - 1))))
    return U / (n1 * n2), 0.5 * math.erfc(((U - n1 * n2 / 2) / s) / math.sqrt(2)) if s else 1.0


def fisher_p(a, b, c, d):               # P(X >= a) при фиксированных краях, гипергеометрия
    from math import comb
    n1, K, N = a + b, a + c, a + b + c + d
    return sum(comb(K, k) * comb(N - K, n1 - k) for k in range(a, min(n1, K) + 1)) / comb(N, n1)


def analyze():
    p = jload(os.path.join(D, "prereg.json")); c = jload(os.path.join(D, "counts.json"))
    xr = jload(os.path.join(HERE, "data/cross/pairs.json.gz"))
    seal = sha(p)
    for r in p["пары"]:
        r["before"], r["after"] = c[r["q_before"]], c[r["q_after"]]
        r["papers"] = span(xr[f"{r['a']}|{r['b']}"], 2017, 2024)
    H = [r for r in p["пары"] if r["group"] == "Hole"]; Rn = [r for r in p["пары"] if r["group"] != "Hole"]
    say("# Патенты: идут ли патенты за дырами Hole? (2000–2014 → 2017–2024)\n")
    say(f"Печать правил (должна совпасть с 09c2c420…): {seal}\n")
    say("| группа | пар | медиана патентов до 2015 | медиана 2017–2024 | пар с ≥5 патентами 2017–2024 | стали темой статей |\n|---|---|---|---|---|---|")
    for g, G in (("Hole (топ-10%)", H), ("случайные дыры", Rn)):
        say(f"| {g} | {len(G)} | {np.median([r['before'] for r in G]):.0f} | {np.median([r['after'] for r in G]):.0f} |"
            f" {sum(r['after'] >= 5 for r in G)} | {sum(r['papers'] >= 10 for r in G)} |")
    a = sum(r["after"] >= 5 for r in H); b = len(H) - a; cc = sum(r["after"] >= 5 for r in Rn); d = len(Rn) - cc
    p1 = fisher_p(a, b, cc, d)
    say(f"\nH1 (больше пар с ≥5 патентами): {a}/{len(H)} против {cc}/{len(Rn)}, p = {p1:.3g} → {'ПОДТВЕРЖДЕНО' if p1 < .05 else 'НЕ ПОДТВЕРЖДЕНО'}")
    g = lambda G: np.array([r["after"] / (r["before"] + 1) for r in G])
    A2, p2 = mw_p(g(H), g(Rn))
    say(f"H2 (рост патентов): вероятность превосходства {A2:.2f}, p = {p2:.3g} → {'ПОДТВЕРЖДЕНО' if p2 < .05 else 'НЕ ПОДТВЕРЖДЕНО'}")
    T = [r for r in p["пары"] if r["papers"] >= 10]; N = [r for r in p["пары"] if r["papers"] < 10]
    if T:
        A3, p3 = mw_p(np.array([r["after"] for r in T], float), np.array([r["after"] for r in N], float))
        say(f"H3 (наука → патенты): темы статей ({len(T)}) против остальных ({len(N)}): вероятность превосходства {A3:.2f},"
            f" p = {p3:.3g} → {'ПОДТВЕРЖДЕНО' if p3 < .05 else 'НЕ ПОДТВЕРЖДЕНО'}")
    y = np.array([r["after"] >= 5 for r in p["пары"]], float)
    if 0 < y.sum() < len(y):
        say(f"Доп.: AUC Hole = {auc(np.array([r['hole'] for r in p['пары']]), y):.3f},"
            f" AUC популярности = {auc(np.array([r['pop'] for r in p['пары']]), y):.3f}")
    say("\nБольше всего патентов 2017–2024 (Hole):")
    for r in sorted(H, key=lambda r: -r["after"])[:12]:
        say(f"- [{r['field']}] {r['ta']} + {r['tb']}: до 2015 = {r['before']}, 2017–2024 = {r['after']}, статей 2017–24 = {r['papers']}")
    say("\nБольше всего патентов 2017–2024 (случайные):")
    for r in sorted(Rn, key=lambda r: -r["after"])[:8]:
        say(f"- [{r['field']}] {r['ta']} + {r['tb']}: до 2015 = {r['before']}, 2017–2024 = {r['after']}, статей 2017–24 = {r['papers']}")
    open(os.path.join(R, "patents.md"), "w").write("\n".join(out) + "\n")


if __name__ == "__main__":
    os.chdir(HERE); globals()[sys.argv[1]]()
