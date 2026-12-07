#!/usr/bin/env python3
"""Проверка запечатанной гипотезы о микрохимеризме (prereg.json) на TCGA BRCA. Путь к данным — аргумент."""
import gzip, json, math, os, sys
import numpy as np, pandas as pd
from scipy import stats
D = sys.argv[1]; HERE = os.path.dirname(os.path.abspath(__file__)); out = []
def say(s=""): print(s, flush=True); out.append(s)
X = pd.read_csv(os.path.join(D, "HiSeqV2.gz"), sep="\t", index_col=0)
C = pd.read_csv(os.path.join(D, "BRCA_clinicalMatrix"), sep="\t", index_col=0)
Y = [g for g in "RPS4Y1 DDX3Y KDM5D UTY EIF1AY USP9Y ZFY NLGN4Y".split() if g in X.index]
XH = [g for g in "RPS4X DDX3X KDM5C KDM6A EIF1AX USP9X ZFX NLGN4X".split() if g in X.index]
CD8 = [g for g in "CD8A CD8B GZMA GZMB PRF1".split() if g in X.index]
prim = [s for s in X.columns if s[13:15] == "01" and s in C.index]
sex = C.loc[prim, "gender"].str.upper()
ys = X.loc[Y, prim].mean(); male = ys[sex == "MALE"]; fem = ys[sex == "FEMALE"]
thr = np.percentile(male, 5) if len(male) >= 5 else 3.0
keep = fem[fem < thr].index
say("# Микрохимеризм: след мужских клеток в опухолях груди женщин (TCGA BRCA)\n")
say(f"Печать плана: {open(os.path.join(HERE, 'seal.txt')).read().strip()}\n")
say(f"Первичных опухолей: {len(prim)}; женщин: {len(fem)}; мужчин: {len(male)}; порог исключения Y-оценки: {thr:.2f}; женщин в анализе: {len(keep)}")
say(f"Y-гены: {', '.join(Y)}; X-гомологи: {', '.join(XH)}; CD8-гены: {', '.join(CD8)}\n")
y = ys[keep]; xs = X.loc[XH, keep].mean(); cd = X.loc[CD8, keep].mean()
ndet = (X.loc[Y, keep] > 0).sum(); trace = ndet >= 3
say(f"Y-оценка у женщин: медиана {y.median():.3f}, 95-й процентиль {y.quantile(.95):.3f} (у мужчин медиана {male.median():.2f})")
say(f"Женщин с Y-следом (≥ 3 Y-гена > 0): {int(trace.sum())} из {len(keep)}\n")
r, p = stats.spearmanr(y, cd); p1 = p / 2 if r > 0 else 1 - p / 2
say(f"H1 (главная): Спирмен(Y, CD8) = {r:+.3f}, односторонний p = {p1:.2g} → {'ПОДТВЕРЖДЕНО' if p1 < 0.01 and r > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")
ry, rc, rx = (stats.rankdata(v) for v in (y, cd, xs))
res = lambda a, b: a - np.polyval(np.polyfit(b, a, 1), b)
pr = np.corrcoef(res(ry, rx), res(rc, rx))[0, 1]; n = len(ry); t = pr * math.sqrt((n - 3) / (1 - pr ** 2)); pp = 1 - stats.t.cdf(t, n - 3)
say(f"H2: частная корреляция Y и CD8 при учёте X-гомологов = {pr:+.3f}, односторонний p = {pp:.2g} → {'ПОДТВЕРЖДЕНО' if pp < 0.01 and pr > 0 else 'НЕ ПОДТВЕРЖДЕНО'}")
if 0 < trace.sum() < len(trace):
    u = stats.mannwhitneyu(cd[trace], cd[~trace], alternative="greater")
    say(f"H3: CD8 у женщин с Y-следом {cd[trace].median():.2f} против {cd[~trace].median():.2f}, Манн-Уитни p = {u.pvalue:.2g} → {'ПОДТВЕРЖДЕНО' if u.pvalue < 0.05 else 'НЕ ПОДТВЕРЖДЕНО'}")
else: say("H3: не проверяется — группа с Y-следом пуста или включает всех")
cl = C.loc[keep]
if "_OS" in cl and "_OS_IND" in cl:
    T, E = pd.to_numeric(cl["_OS"], errors="coerce"), pd.to_numeric(cl["_OS_IND"], errors="coerce")
else:
    dd, df = (pd.to_numeric(cl.get(k), errors="coerce") for k in ("days_to_death", "days_to_last_followup"))
    T, E = dd.fillna(df), dd.notna().astype(float)
ok = T.notna() & E.notna() & (T > 0)
if ok.sum() > 50 and 0 < trace[ok].sum() < ok.sum():
    t_, e_, g_ = T[ok].values, E[ok].values, trace[ok].values
    O = V = Ex = 0.0
    for tt in np.unique(t_[e_ == 1]):
        atrisk = t_ >= tt; n_ = atrisk.sum(); n1 = (atrisk & g_).sum(); d = ((t_ == tt) & (e_ == 1)).sum(); d1 = ((t_ == tt) & (e_ == 1) & g_).sum()
        O += d1; Ex += d * n1 / n_; V += d * (n1 / n_) * (1 - n1 / n_) * (n_ - d) / max(1, n_ - 1)
    z = (O - Ex) / math.sqrt(V); pl = stats.norm.cdf(z)
    say(f"H4: смертей у женщин с Y-следом {O:.0f} при ожидаемых {Ex:.1f} (z = {z:+.2f}), односторонний p = {pl:.2g} → {'ПОДТВЕРЖДЕНО' if pl < 0.05 else 'НЕ ПОДТВЕРЖДЕНО'}")
else: say("H4: не проверяется — нет данных выживания или пустая группа")
for g in ("ACTB", "GAPDH"):
    if g in X.index: rr, _ = stats.spearmanr(y, X.loc[g, keep]); say(f"Контроль: Спирмен(Y, {g}) = {rr:+.3f}")
rx_, _ = stats.spearmanr(y, xs); say(f"Контроль: Спирмен(Y, X-гомологи) = {rx_:+.3f}")
open(os.path.join(HERE, "..", "results", "microchimerism_tcga.md"), "w").write("\n".join(out) + "\n")
