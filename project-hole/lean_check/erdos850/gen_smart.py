#!/usr/bin/env python3
"""Generate a Lean file proving the Erdős 850 bound up to N with the smart certificate.

The library part (everything in Erdos850Smart.lean before the small instance) is copied; the
instance splits `walk … Pl 1 1 = true` into kernel-checked pieces (`decide +kernel`) of bounded
cost, glued by `W_cons` / `PW_step` lemmas.  The Python walk mirrors the Lean `walk` exactly;
if it did not, the generated proof would simply fail to check.

usage: gen_smart.py N COST_LIMIT out.lean            (one file)
       gen_smart.py N COST_LIMIT Dir/Name.lean K       (K leaf modules NameP/Part*.lean that build in
                                                        parallel, NameP/Defs.lean, and Name.lean)
"""
import sys, math

N = int(float(sys.argv[1])); C = int(float(sys.argv[2])); OUT = sys.argv[3]
sys.setrecursionlimit(1_000_000)
sys.set_int_max_str_digits(0)
L = N + 2
Rb = 2
while Rb ** 3 < 2 * L or Rb ** 3 <= N + 4:
    Rb += 1
sv = bytearray([1]) * Rb; sv[0] = sv[1] = 0
for i in range(2, int(Rb ** .5) + 1):
    if sv[i]: sv[i*i::i] = bytearray(len(sv[i*i::i]))
P = [i for i in range(Rb) if sv[i]]

def tcost(v, r):
    return 1 if 2 * v <= r * r * r else 60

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
        if 2 * v > r ** 3: stats["cand"] += 1
        return tcost(v, r), None
    p = P[i]
    if Rb <= r * p or L < v * p:
        if 2 * v > r ** 3: stats["cand"] += 1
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
lib = "import Erdos850SmartLib\n\nnamespace Erdos850Smart\n\n"
K = int(sys.argv[4]) if len(sys.argv) > 4 else 0
inst = f"""/-! ## Instance: N = {N} (Rb = {Rb}, {len(P)} primes, cost limit {C}) -/

def Pl : List ℕ := [{", ".join(map(str, P))}]
def Ml : ℕ := {M}
def Rbn : ℕ := {Rb}
def LLn : ℕ := {L}
def Tn : ℕ → ℕ → Bool := tst Ml ({Rb} * {Rb} * {Rb})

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
tail = f"""
theorem walk_all : walk Rbn LLn Tn Pl 1 1 = true := {top}

theorem erdos_850_bound : ∀ x y : ℕ, x ≠ y → x ≤ {N} → y ≤ {N} →
    ¬ (x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors
      ∧ (x + 2).primeFactors = (y + 2).primeFactors) :=
  bounded (Pl := Pl) (M := Ml) (Rb := {Rb}) (N := {N}) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by norm_num) (by norm_num) walk_all

/-- negative control: the same check rejects an impossible strengthening (lcm ≥ 4y fails at y = 2). -/
theorem neg_ctrl : okY Ml ({Rb} * {Rb} * {Rb}) 2 = true ∧ ¬ (4 * 2 ≤ Nat.lcm (Nat.lcm (bval Ml 2) (bval Ml 3)) (bval Ml 4)) := by
  decide +kernel

end Erdos850Smart

#print axioms Erdos850Smart.erdos_850_bound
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
