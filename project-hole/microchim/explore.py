#!/usr/bin/env python3
"""Разведка после запечатанной проверки (не гипотезы): не объясняется ли H4 путаницей — центром сбора, возрастом, стадией, подтипом."""
import math, os, sys
import numpy as np, pandas as pd
from scipy import stats
D = sys.argv[1]; HERE = os.path.dirname(os.path.abspath(__file__)); out = []
def say(s=""): print(s, flush=True); out.append(s)
X = pd.read_csv(os.path.join(D, "HiSeqV2.gz"), sep="\t", index_col=0); C = pd.read_csv(os.path.join(D, "BRCA_clinicalMatrix"), sep="\t", index_col=0)
Y = "RPS4Y1 DDX3Y KDM5D UTY EIF1AY USP9Y ZFY NLGN4Y".split()
prim = [s for s in X.columns if s[13:15] == "01" and s in C.index]
keep = [s for s in prim if str(C.loc[s, "gender"]).upper() == "FEMALE"]
trace = ((X.loc[Y, keep] > 0).sum() >= 3); cl = C.loc[keep].copy(); cl["trace"] = trace
dd, df = (pd.to_numeric(cl[k], errors="coerce") for k in ("days_to_death", "days_to_last_followup"))
cl["T"] = dd.fillna(df); cl["E"] = dd.notna().astype(float)  # то же определение, что в analyze.py
cl["site"] = [s[5:7] for s in keep]; cl["age"] = pd.to_numeric(cl.get("age_at_initial_pathologic_diagnosis"), errors="coerce")
cl["stage"] = cl.get("AJCC_Stage_nature2012", cl.get("pathologic_stage")); cl["pam50"] = cl.get("PAM50Call_RNAseq")
def logrank(df, strata):
    O = Ex = V = 0.0
    for _, g in df.groupby(strata):
        t_, e_, g_ = g["T"].values, g["E"].values, g["trace"].values.astype(bool)
        for tt in np.unique(t_[e_ == 1]):
            r = t_ >= tt; n = r.sum(); n1 = (r & g_).sum(); d = ((t_ == tt) & (e_ == 1)).sum(); d1 = ((t_ == tt) & (e_ == 1) & g_).sum()
            O += d1; Ex += d * n1 / n; V += d * (n1 / n) * (1 - n1 / n) * (n - d) / max(1, n - 1)
    z = (O - Ex) / math.sqrt(V); return O, Ex, z, stats.norm.cdf(z)
ok = cl[cl["T"].notna() & cl["E"].notna() & (cl["T"] > 0)].copy()
ok["agegrp"] = pd.qcut(ok["age"], 3, labels=False); ok["one"] = 0
say("# Разведка: объясняется ли связь Y-следа с выживаемостью путаницей? (придумано после проверки)\n")
say(f"Наблюдение (длительность): медиана у женщин с Y-следом {ok.loc[ok.trace, 'T'].median():.0f} дн., без — {ok.loc[~ok.trace, 'T'].median():.0f} дн.")
say(f"Возраст: {ok.loc[ok.trace, 'age'].median():.0f} против {ok.loc[~ok.trace, 'age'].median():.0f} лет\n")
tab = cl.groupby("site")["trace"].agg(["sum", "count"]); tab = tab[tab["count"] >= 15]; tab["доля"] = tab["sum"] / tab["count"]
chi = stats.chi2_contingency(np.array([tab["sum"], tab["count"] - tab["sum"]]))
say(f"Y-след по центрам сбора (≥ 15 образцов): доля от {tab['доля'].min():.0%} до {tab['доля'].max():.0%}, χ² p = {chi[1]:.2g}")
say("Самые «Y-положительные» центры: " + ", ".join(f"{i} {r['доля']:.0%} ({int(r['count'])})" for i, r in tab.sort_values("доля", ascending=False).head(5).iterrows()) + "\n")
for lab, st in (("без поправки", "one"), ("по центру сбора", "site"), ("по возрасту (трети)", "agegrp"), ("по подтипу PAM50", "pam50"), ("по стадии", "stage")):
    sub = ok.dropna(subset=[st]) if st != "one" else ok
    O, Ex, z, p = logrank(sub, st); say(f"- лог-ранг {lab}: смертей {O:.0f} при ожидаемых {Ex:.1f}, z = {z:+.2f}, p = {p:.2g}")
open(os.path.join(HERE, "..", "results", "microchimerism_explore.md"), "w").write("\n".join(out) + "\n")
