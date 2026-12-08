#!/usr/bin/env python3
"""Generate a Lean file proving the Benelux CENSUS completeness up to N (every y <= N with rad y * rad (y+1) <= 2y is in a list).

The library part (everything in Erdos850Smart.lean before the small instance) is copied; the
instance splits `walk … Pl 1 1 = true` into kernel-checked pieces (`decide +kernel`) of bounded
cost, glued by `W_cons` / `PW_step` lemmas.  The Python walk mirrors the Lean `walk` exactly;
if it did not, the generated proof would simply fail to check.

usage: gen_census.py N COST_LIMIT census.txt out.lean [K]   (census.txt: lines `y rad(y) rad(y+1)`, y <= N)
"""
import sys, math

N = int(float(sys.argv[1])); C = int(float(sys.argv[2])); CENSUS = sys.argv[3]; OUT = sys.argv[4]
PAIRS = sys.argv[5] if len(sys.argv) > 5 else None
sys.setrecursionlimit(1_000_000)
sys.set_int_max_str_digits(0)
L = N + 1
Rb = 2
while Rb * Rb <= 2 * L:
    Rb += 1
sv = bytearray([1]) * Rb; sv[0] = sv[1] = 0
for i in range(2, int(Rb ** .5) + 1):
    if sv[i]: sv[i*i::i] = bytearray(len(sv[i*i::i]))
P = [i for i in range(Rb) if sv[i]]

def tcost(v, r):
    return 1 if 2 * v < r * r else 60

out = []        # generated theorem texts
cnt = [0]
stats = {"leaves": 0, "glue": 0, "cand": 0}

def name():
    cnt[0] += 1
    return f"w{cnt[0]}"

def leaf_W(i, v, r):
    n = name(); stats["leaves"] += 1
    out.append(f"theorem {n} : W {i} {v} {r} = true := by decide +kernel")
    return n

def leaf_PW(i, p, r, k, w):
    n = name(); stats["leaves"] += 1
    out.append(f"theorem {n} : PW {i} {p} {r} {k} {w} = true := by decide +kernel")
    return n

def gen_W(i, v, r):
    """returns (cost, theorem name or None)"""
    if i == len(P):
        if 2 * v >= r * r: stats["cand"] += 1
        return tcost(v, r), None
    p = P[i]
    if Rb <= r * p or L < v * p:
        if 2 * v >= r * r: stats["cand"] += 1
        return tcost(v, r), None
    c1, n1 = gen_PW(i, p, r, 64, v * p)
    c2, n2 = gen_W(i + 1, v, r)
    cost = c1 + c2 + 1
    if cost <= C:
        return cost, None
    if n1 is None: n1 = leaf_PW(i, p, r, 64, v * p)
    if n2 is None: n2 = leaf_W(i + 1, v, r)
    n = name(); stats["glue"] += 1
    out.append(f"theorem {n} : W {i} {v} {r} = true := W_cons {i} {p} {v} {r} (by decide +kernel) rfl {n1} {n2}")
    return cost, n

def gen_PW(i, p, r, k, w):
    if k == 0:
        raise SystemExit("fuel exhausted")
    if L < w:
        return 1, None
    c1, n1 = gen_W(i + 1, w, r * p)
    c2, n2 = gen_PW(i, p, r, k - 1, w * p)
    cost = c1 + c2 + 1
    if cost <= C:
        return cost, None
    if n1 is None: n1 = leaf_W(i + 1, w, r * p)
    if n2 is None: n2 = leaf_PW(i, p, r, k - 1, w * p)
    n = name(); stats["glue"] += 1
    out.append(f"theorem {n} : PW {i} {p} {r} {k} {w} = true := PW_step {i} {p} {r} {k - 1} {w} rfl {n1} {n2}")
    return cost, n

total, top = gen_W(0, 1, 1)
if top is None:
    top = leaf_W(0, 1, 1)

M = math.prod(P)
lib = ("import PairsLib\n" if PAIRS else "import CensusLib\n") + "\nnamespace Erdos850Smart\n\n"
K = int(sys.argv[6]) if len(sys.argv) > 6 else 0
Ls = [int(l.split()[0]) for l in open(CENSUS) if l.strip() and l[0] != '#']
assert all(1 <= y <= N for y in Ls)
Ps = []
if PAIRS:
    for l in open(PAIRS):
        w = l.split()
        if len(w) == 3 and w[0] in ('kind1', 'kind2'):
            x = int(w[1].split('=')[1]); y = int(w[2].split('=')[1])
            if y <= N: Ps.append((int(w[0][-1]), x, y))
inst = f"""/-! ## Instance: N = {N} (Rb = {Rb}, {len(P)} primes, cost limit {C}) -/

def Pl : List ℕ := [{", ".join(map(str, P))}]
def Ml : ℕ := {M}
def Rbn : ℕ := {Rb}
def LLn : ℕ := {L}
def Lsn : List ℕ := [{", ".join(map(str, Ls))}]\ndef Psn : List (ℕ × ℕ × ℕ) := [{", ".join(f'({k}, {x}, {y})' for k, x, y in Ps)}]
def Tn : ℕ → ℕ → Bool := tstC Ml ({Rb} * {Rb} * {Rb}) Lsn

def W (i v r : ℕ) : Bool := walk Rbn LLn Tn (Pl.drop i) v r
def PW (i p r k w : ℕ) : Bool := pows (fun w => walk Rbn LLn Tn (Pl.drop (i + 1)) w (r * p)) p LLn k w

theorem W_cons (i p v r : ℕ) (hd : Pl.drop i = p :: Pl.drop (i + 1))
    (hc : (Nat.ble Rbn (r * p) || Nat.blt LLn (v * p)) = false)
    (h1 : PW i p r 64 (v * p) = true) (h2 : W (i + 1) v r = true) : W i v r = true := by
  unfold W PW at *
  rw [hd]
  simp only [walk, hc, Bool.cond_false, Bool.and_eq_true]
  exact ⟨h1, h2⟩

theorem PW_step (i p r k w : ℕ) (hc : Nat.blt LLn w = false)
    (h1 : walk Rbn LLn Tn (Pl.drop (i + 1)) w (r * p) = true) (h2 : PW i p r k (w * p) = true) :
    PW i p r (k + 1) w = true := by
  unfold PW at *
  simp only [pows, hc, Bool.cond_false, Bool.and_eq_true]
  exact ⟨h1, h2⟩
"""
body = chr(10).join(out)
pairs_thm = f"""/-- Pairs: for x < y ≤ N the pairs of either kind are EXACTLY the listed ones. -/
theorem pairs_exact_bound : ∀ x y : ℕ, 1 ≤ x → x < y → y ≤ {N} →
    ((x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors ↔ (1, x, y) ∈ Psn) ∧
     (x.primeFactors = (y + 1).primeFactors ∧ (x + 1).primeFactors = y.primeFactors ↔ (2, x, y) ∈ Psn)) := by
  obtain ⟨hMsq, hMc⟩ := M_facts (Pl := Pl) (M := Ml) (Rb := {Rb})
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  exact pairs_exact (Rb := {Rb}) (M := Ml) (R3 := {Rb} * {Rb} * {Rb}) (N := {N}) (Ls := Lsn) (Ps := Psn)
    hMsq hMc le_rfl (by norm_num) (fun y h1 h2 h3 => census_bound y h1 h2 h3)
    (by decide +kernel) (by decide +kernel)

/-- negative controls: with an empty pair list the search at y = 8 must fail (pair (2, 8) exists),
and a non-pair is rejected by the validity check. -/
theorem neg_ctrl_pairs : okPairs Ml ({Rb} * {Rb} * {Rb}) [] 8 = false ∧
    pairValid Ml ({Rb} * {Rb} * {Rb}) (1, 2, 9) = false := by
  decide +kernel

""" if PAIRS else ""
tail = f"""
theorem walk_all : walk Rbn LLn Tn Pl 1 1 = true := {top}

/-- Census completeness: every y ≤ N with rad y * rad (y+1) ≤ 2y is in the explicit list. -/
theorem census_bound : ∀ y : ℕ, 1 ≤ y → y ≤ {N} → rad y * rad (y + 1) ≤ 2 * y → y ∈ Lsn :=
  fun y h1 h2 h3 => census_complete (Pl := Pl) (M := Ml) (Rb := {Rb}) (N := {N}) (Ls := Lsn)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by norm_num) (by norm_num) walk_all h1 h2 h3

{pairs_thm}

/-- negative control: with an empty list the check must fail at y = 8 (8 is a census member). -/
theorem neg_ctrl : okC Ml ({Rb} * {Rb} * {Rb}) [] 8 = false := by
  decide +kernel

end Erdos850Smart

#print axioms Erdos850Smart.census_bound
{'#print axioms Erdos850Smart.pairs_exact_bound' if PAIRS else ''}
"""
if K == 0:
    open(OUT, "w", encoding="utf-8").write(lib + inst + "\n" + body + "\n" + tail)
else:
    import os
    main = OUT[:-5] if OUT.endswith(".lean") else OUT
    # parts live in NameP/, not Name/: `leanchecker Name` replays every module whose name starts
    # with Name, so keeping the parts outside that prefix lets each module be replayed on its own
    base = main + "P"
    name = os.path.basename(base); os.makedirs(base, exist_ok=True)
    leaves = [t for t in out if t.endswith("by decide +kernel")]
    glue = [t for t in out if not t.endswith("by decide +kernel")]
    open(f"{base}/Defs.lean", "w", encoding="utf-8").write(lib + inst + "\nend Erdos850Smart\n")
    parts = []
    for j in range(K):
        chunk = leaves[j::K]
        if not chunk: continue
        parts.append(f"{name}.Part{j}")
        open(f"{base}/Part{j}.lean", "w", encoding="utf-8").write(
            f"import {name}.Defs\n\nnamespace Erdos850Smart\n\n" + "\n".join(chunk) + "\n\nend Erdos850Smart\n")
    imports = "\n".join(f"import {p}" for p in parts)
    open(main + ".lean", "w", encoding="utf-8").write(
        f"{imports}\n\n-- thousands of glue theorems: elaborate them one by one, not one thread each\nset_option Elab.async false\n\nnamespace Erdos850Smart\n\n" + "\n".join(glue) + "\n" + tail)
print(f"N={N} Rb={Rb} primes={len(P)} total_cost={total} leaves={stats['leaves']} glue={stats['glue']} candidates={stats['cand']}")
