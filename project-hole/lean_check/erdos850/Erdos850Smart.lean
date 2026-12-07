/-
Erdős problem 850 (Erdős–Woods), bounded — "smart" certificate.

Statement (as in Formal Conjectures `Erdos850.erdos_850`): no x ≠ y ≤ N with
  x, y;  x+1, y+1;  x+2, y+2   having equal sets of prime factors.

Write rad n = ∏ p ∈ n.primeFactors, p.  For a solution x < y, rad(y+i) = rad(x+i) divides
both y+i and x+i, hence y − x; so lcm(rad y, rad(y+1), rad(y+2)) ≤ y − x < y.

* Sieve lemma (no computation): if rad(n)³ ≥ 2n for n = y, y+1, y+2, then
  lcm(rad y, rad(y+1), rad(y+2)) ≥ rad y · rad(y+1) · rad(y+2) / 2 > y.  So only y with some
  "candidate" n ∈ {y, y+1, y+2}, rad(n)³ < 2n, need a check.
* Candidates: rad(n) < Rb (Rb³ ≥ 2L), so n is built from primes < Rb with a small radical.
  `walk` enumerates every n ≤ L with rad(n) < Rb (proved complete: `walk_sound`), and at each
  candidate runs `okY` at y = n, n − 1, n − 2.
* `okY`: explicit squarefree divisors of y, y+1, y+2 with lcm ≥ y.  For a number m: g = gcd(m, M)
  (M = product of all primes < Rb), D = m with its Rb-smooth part removed (computed by a loop;
  the kernel only checks D ∣ m and gcd(D, M) = 1), D < Rb³, so D ∈ {1, p, pq, p²}; a Newton
  square root decides the p² case.  Everything is checked by `decide +kernel` (no native code).
-/
import Mathlib

namespace Erdos850Smart

/-! ## Radical and the elementary lemmas -/

def rad (n : ℕ) : ℕ := ∏ p ∈ n.primeFactors, p

theorem rad_dvd (n : ℕ) : rad n ∣ n := Nat.prod_primeFactors_dvd n

theorem rad_pos (n : ℕ) : 0 < rad n :=
  Finset.prod_pos (fun p hp => (Nat.prime_of_mem_primeFactors hp).pos)

theorem le_rad {n q : ℕ} (hq : q ∈ n.primeFactors) : q ≤ rad n :=
  Nat.le_of_dvd (rad_pos n) (Finset.dvd_prod_of_mem _ hq)

theorem rad_one : rad 1 = 1 := by simp [rad]

theorem rad_mul_coprime {a b : ℕ} (h : Nat.Coprime a b) : rad (a * b) = rad a * rad b := by
  unfold rad
  rw [Nat.Coprime.primeFactors_mul h]
  exact Finset.prod_union h.disjoint_primeFactors

theorem rad_prime_pow {p e : ℕ} (hp : p.Prime) (he : e ≠ 0) : rad (p ^ e) = p := by
  unfold rad
  rw [Nat.primeFactors_prime_pow he hp, Finset.prod_singleton]

/-- In a solution, rad(y+i) divides y − x. -/
theorem rad_dvd_sub {x y i : ℕ} (hxy : x < y) (h : (x + i).primeFactors = (y + i).primeFactors) :
    rad (y + i) ∣ y - x := by
  have h1 : rad (y + i) ∣ y + i := rad_dvd _
  have h2 : rad (y + i) ∣ x + i := by
    have : rad (y + i) = rad (x + i) := by unfold rad; rw [h]
    rw [this]; exact rad_dvd _
  have := Nat.dvd_sub h1 h2
  rwa [show y + i - (x + i) = y - x by omega] at this

/-- Sieve lemma: three numbers with large radicals have lcm of radicals above y. -/
theorem lcm3_gt {y a b c : ℕ} (hy : 1 ≤ y) (ha : a ∣ y) (hb : b ∣ y + 1) (hc : c ∣ y + 2)
    (ha3 : 2 * y ≤ a * a * a) (hb3 : 2 * (y + 1) ≤ b * b * b) (hc3 : 2 * (y + 2) ≤ c * c * c) :
    y < Nat.lcm (Nat.lcm a b) c := by
  have hab : Nat.Coprime a b := by
    have h1 := (Nat.gcd_dvd_left a b).trans ha
    have h2 := (Nat.gcd_dvd_right a b).trans hb
    have := Nat.dvd_sub h2 h1
    rw [show y + 1 - y = 1 by omega] at this
    exact Nat.dvd_one.mp this
  have hbc : Nat.Coprime b c := by
    have h1 := (Nat.gcd_dvd_left b c).trans hb
    have h2 := (Nat.gcd_dvd_right b c).trans hc
    have := Nat.dvd_sub h2 h1
    rw [show y + 2 - (y + 1) = 1 by omega] at this
    exact Nat.dvd_one.mp this
  have hac : Nat.gcd a c ≤ 2 := by
    have h1 := (Nat.gcd_dvd_left a c).trans ha
    have h2 := (Nat.gcd_dvd_right a c).trans hc
    have := Nat.dvd_sub h2 h1
    rw [show y + 2 - y = 2 by omega] at this
    exact Nat.le_of_dvd (by norm_num) this
  have ha0 : 0 < a := Nat.pos_of_dvd_of_pos ha (by omega)
  have hb0 : 0 < b := Nat.pos_of_dvd_of_pos hb (by omega)
  have hc0 : 0 < c := Nat.pos_of_dvd_of_pos hc (by omega)
  rw [Nat.Coprime.lcm_eq_mul hab]
  have hg : Nat.gcd (a * b) c = Nat.gcd a c := Nat.Coprime.gcd_mul_right_cancel a hbc
  have hgl := Nat.gcd_mul_lcm (a * b) c
  rw [hg] at hgl
  -- (abc)^3 ≥ 8 y (y+1)(y+2) > (2y)^3
  have hcube : 2 * y < a * b * c := by
    by_contra hle
    push Not at hle
    have h3 : (a * b * c) * (a * b * c) * (a * b * c) ≤ (2 * y) * (2 * y) * (2 * y) :=
      Nat.mul_le_mul (Nat.mul_le_mul hle hle) hle
    have e : (a * b * c) * (a * b * c) * (a * b * c) = (a * a * a) * (b * b * b) * (c * c * c) := by
      ring
    rw [e] at h3
    have h4 : (2 * y) * (2 * (y + 1)) * (2 * (y + 2)) ≤ (a * a * a) * (b * b * b) * (c * c * c) :=
      Nat.mul_le_mul (Nat.mul_le_mul ha3 hb3) hc3
    nlinarith
  have hlpos : 0 < Nat.lcm (a * b) c := Nat.lcm_pos (Nat.mul_pos ha0 hb0) hc0
  nlinarith

/-! ## Squarefree divisors from the kernel computation -/

theorem sqf_dvd {b d : ℕ} (hb : Squarefree b) (hd : d ≠ 0)
    (h : ∀ p, p.Prime → p ∣ b → p ∣ d) : b ∣ d := by
  have hb0 : b ≠ 0 := hb.ne_zero
  rw [← Nat.factorization_le_iff_dvd hb0 hd, Finsupp.le_def]
  intro p
  by_cases hp : p.Prime
  · by_cases hpb : p ∣ b
    · have h1 : b.factorization p ≤ 1 := (Nat.squarefree_iff_factorization_le_one hb0).mp hb p
      have h2 : 1 ≤ d.factorization p := (hp.dvd_iff_one_le_factorization hd).mp (h p hp hpb)
      omega
    · simp [Nat.factorization_eq_zero_of_not_dvd hpb]
  · simp [Nat.factorization_eq_zero_of_not_prime b hp]

/-- Key lemma: in a solution with x < y, every squarefree divisor of y + i divides y − x. -/
theorem key {x y : ℕ} (hxy : x < y) (i : ℕ)
    (h : (x + i).primeFactors = (y + i).primeFactors) (b : ℕ) (hb : Squarefree b)
    (hbd : b ∣ y + i) : b ∣ y - x := by
  apply sqf_dvd hb (by omega)
  intro p hp hpb
  have hpy : p ∈ (y + i).primeFactors :=
    Nat.mem_primeFactors.mpr ⟨hp, dvd_trans hpb hbd, by omega⟩
  rw [← h] at hpy
  have hpx : p ∣ x + i := (Nat.mem_primeFactors.mp hpy).2.1
  have hsub : p ∣ (y + i) - (x + i) := Nat.dvd_sub (dvd_trans hpb hbd) hpx
  rwa [show y + i - (x + i) = y - x by omega] at hsub

/-- Remove the part of `n` sharing primes with `h` (unverified loop; results are re-checked). -/
def strip : ℕ → ℕ → ℕ → ℕ
  | 0, n, _ => n
  | k + 1, n, h => bif Nat.beq h 1 then n else strip k (n / h) (Nat.gcd (n / h) h)

def Dof (M n : ℕ) : ℕ := strip 64 n (Nat.gcd n M)

/-- Newton iteration for the integer square root (unverified; only used through checks). -/
def isqAux : ℕ → ℕ → ℕ → ℕ
  | 0, _, x => x
  | k + 1, n, x => bif Nat.blt ((x + n / x) / 2) x then isqAux k n ((x + n / x) / 2) else x

def isq (n : ℕ) : ℕ := bif Nat.blt n 2 then n else isqAux 128 n n

def bpOf (s D : ℕ) : ℕ := bif Nat.beq (s * s) D then s else D
def okDOf (s D : ℕ) : Bool :=
  Nat.beq (s * s) D || (Nat.blt (s * s) D && Nat.blt D ((s + 1) * (s + 1)))

def bval (M n : ℕ) : ℕ := Nat.gcd n M * bpOf (isq (Dof M n)) (Dof M n)

def okN (M R3 n : ℕ) : Bool :=
  Nat.beq (n % Dof M n) 0 && Nat.beq (Nat.gcd (Dof M n) M) 1 && Nat.blt (Dof M n) R3 &&
    okDOf (isq (Dof M n)) (Dof M n) && Nat.beq (n % bval M n) 0

def okY (M R3 y : ℕ) : Bool :=
  okN M R3 y && okN M R3 (y + 1) && okN M R3 (y + 2) &&
    Nat.ble y (Nat.lcm (Nat.lcm (bval M y) (bval M (y + 1))) (bval M (y + 2)))

/-- Rough `D < Rb³` (no prime factor below Rb): the chosen part is squarefree. -/
theorem sqf_bpOf {Rb D s : ℕ} (hD0 : 0 < D) (hDR : D < Rb * Rb * Rb)
    (hr : ∀ q, q.Prime → q ∣ D → Rb ≤ q) (h : okDOf s D = true) : Squarefree (bpOf s D) := by
  simp only [okDOf, Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at h
  unfold bpOf
  rcases h with h | ⟨hlo, hhi⟩
  · have hb : Nat.beq (s * s) D = true := by rw [h]; exact Nat.beq_refl D
    rw [hb, Bool.cond_true]
    rw [Nat.squarefree_iff_prime_squarefree]
    intro p hp hpp
    have hs0 : 0 < s := by rcases Nat.eq_zero_or_pos s with h0 | h0 <;> [simp [h0] at h; exact h0] <;> omega
    have hps : p ∣ s := (Dvd.intro _ rfl).trans hpp
    have hpD : p ∣ D := hps.trans (h ▸ Dvd.intro _ rfl)
    have hRp := hr p hp hpD
    have hle : p * p ≤ s := Nat.le_of_dvd hs0 hpp
    have h1 : Rb * Rb ≤ s := le_trans (Nat.mul_le_mul hRp hRp) hle
    have h2 : Rb * Rb * (Rb * Rb) ≤ s * s := Nat.mul_le_mul h1 h1
    rw [h] at h2
    have hRb : 1 ≤ Rb := by
      rcases Nat.eq_zero_or_pos Rb with h0 | h0
      · subst h0; omega
      · exact h0
    have : Rb * Rb * Rb ≤ Rb * Rb * (Rb * Rb) := by
      have := Nat.mul_le_mul_left (Rb * Rb) (show Rb ≤ Rb * Rb from Nat.le_mul_of_pos_left Rb hRb)
      exact this
    omega
  · have hne : Nat.beq (s * s) D = false :=
      Bool.eq_false_iff.mpr (fun h' => by rw [Nat.beq_eq] at h'; omega)
    rw [hne, Bool.cond_false]
    rw [Nat.squarefree_iff_prime_squarefree]
    intro p hp hpp
    obtain ⟨m, hm⟩ := hpp
    have hRp := hr p hp ((Dvd.intro _ rfl).trans (hm ▸ Dvd.intro _ rfl))
    have hm0 : 0 < m := by
      rcases Nat.eq_zero_or_pos m with h0 | h0
      · subst h0; simp at hm; omega
      · exact h0
    rcases Nat.lt_or_ge m 2 with hm1 | hm2
    · have : m = 1 := by omega
      subst this
      rw [mul_one] at hm
      rw [hm] at hlo hhi
      have h1 : s < p := Nat.mul_self_lt_mul_self_iff.mp hlo
      have h2 : p < s + 1 := Nat.mul_self_lt_mul_self_iff.mp hhi
      omega
    · have hq := Nat.minFac_prime (show m ≠ 1 by omega)
      have hqD : m.minFac ∣ D := (Nat.minFac_dvd m).trans (hm ▸ Dvd.intro_left _ rfl)
      have hRq := hr _ hq hqD
      have hqm : m.minFac ≤ m := Nat.minFac_le hm0
      have : Rb * Rb * Rb ≤ D := by
        rw [hm]
        exact Nat.mul_le_mul (Nat.mul_le_mul hRp hRp) (le_trans hRq hqm)
      omega

theorem okN_sound {Rb M R3 n : ℕ} (hM : Squarefree M) (hMc : ∀ q, q.Prime → q < Rb → q ∣ M)
    (hR3 : R3 ≤ Rb * Rb * Rb) (hn : 0 < n) (h : okN M R3 n = true) :
    Squarefree (bval M n) ∧ bval M n ∣ n := by
  simp only [okN, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at h
  obtain ⟨⟨⟨⟨hDn, hDM⟩, hDR⟩, hok⟩, hb⟩ := h
  set D := Dof M n with hDdef
  have hD0 : 0 < D := by
    rcases Nat.eq_zero_or_pos D with h0 | h0
    · rw [h0, Nat.mod_zero] at hDn; omega
    · exact h0
  have hr : ∀ q, q.Prime → q ∣ D → Rb ≤ q := by
    intro q hq hqD
    by_contra hlt
    push Not at hlt
    have h1 : q ∣ Nat.gcd D M := Nat.dvd_gcd hqD (hMc q hq hlt)
    rw [hDM] at h1
    exact hq.one_lt.ne' (Nat.dvd_one.mp h1)
  have hsq := sqf_bpOf hD0 (lt_of_lt_of_le hDR hR3) hr hok
  have hbpD : bpOf (isq D) D ∣ D := by
    unfold bpOf
    cases hc : Nat.beq (isq D * isq D) D
    · simp
    · simp only [Bool.cond_true]
      rw [Nat.beq_eq] at hc
      exact ⟨isq D, hc.symm⟩
  have hcop : Nat.Coprime (Nat.gcd n M) (bpOf (isq D) D) := by
    have h2 : Nat.Coprime D M := hDM
    have h3 : Nat.Coprime (bpOf (isq D) D) M := Nat.Coprime.coprime_dvd_left hbpD h2
    exact (Nat.Coprime.coprime_dvd_right (Nat.gcd_dvd_right n M) h3).symm
  refine ⟨?_, Nat.dvd_of_mod_eq_zero hb⟩
  unfold bval
  exact Nat.squarefree_mul_iff.mpr
    ⟨hcop, Squarefree.squarefree_of_dvd (Nat.gcd_dvd_right n M) hM, hsq⟩

/-- `okY` at y rules out a solution x < y. -/
theorem no_sol_of_okY {Rb M R3 x y : ℕ} (hM : Squarefree M)
    (hMc : ∀ q, q.Prime → q < Rb → q ∣ M) (hR3 : R3 ≤ Rb * Rb * Rb)
    (hx : 0 < x) (hxy : x < y) (hok : okY M R3 y = true)
    (h0 : x.primeFactors = y.primeFactors) (h1 : (x + 1).primeFactors = (y + 1).primeFactors)
    (h2 : (x + 2).primeFactors = (y + 2).primeFactors) : False := by
  simp only [okY, Bool.and_eq_true, Nat.ble_eq] at hok
  obtain ⟨⟨⟨o0, o1⟩, o2⟩, hle⟩ := hok
  obtain ⟨s0, d0⟩ := okN_sound hM hMc hR3 (by omega) o0
  obtain ⟨s1, d1⟩ := okN_sound hM hMc hR3 (by omega) o1
  obtain ⟨s2, d2⟩ := okN_sound hM hMc hR3 (by omega) o2
  have e0 := key hxy 0 (by simpa using h0) _ s0 (by simpa using d0)
  have e1 := key hxy 1 h1 _ s1 d1
  have e2 := key hxy 2 h2 _ s2 d2
  have hl := Nat.lcm_dvd (Nat.lcm_dvd e0 e1) e2
  have := Nat.le_of_dvd (by omega) hl
  omega

/-! ## Complete enumeration of numbers with a small radical -/

/-- Test at a node: `v` with radical `r`; if `v` is a candidate, check y = v, v−1, v−2. -/
def tst (M R3 v r : ℕ) : Bool :=
  Nat.ble (2 * v) (r * r * r) ||
    (okY M R3 v && (Nat.ble v 1 || okY M R3 (v - 1)) && (Nat.ble v 2 || okY M R3 (v - 2)))

def pows (f : ℕ → Bool) (p L : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | k + 1, w => bif Nat.blt L w then true else f w && pows f p L k (w * p)

def walk (Rb L : ℕ) (T : ℕ → ℕ → Bool) : List ℕ → ℕ → ℕ → Bool
  | [], v, r => T v r
  | p :: ps, v, r => bif Nat.ble Rb (r * p) || Nat.blt L (v * p) then T v r
      else walk Rb L T ps v r && pows (fun w => walk Rb L T ps w (r * p)) p L 64 (v * p)

theorem pows_sound (f : ℕ → Bool) (p L : ℕ) (hp : 0 < p) :
    ∀ k w, pows f p L k w = true → ∀ e, e < k → w * p ^ e ≤ L → f (w * p ^ e) = true := by
  intro k
  induction k with
  | zero => intro w h; simp [pows] at h
  | succ k ih =>
    intro w h e he hle
    unfold pows at h
    cases hc : Nat.blt L w
    · simp only [hc, Bool.cond_false, Bool.and_eq_true] at h
      rcases e with _ | e
      · simpa using h.1
      · have := ih (w * p) h.2 e (by omega) (by rw [pow_succ] at hle; linarith [hle])
        rwa [mul_assoc, ← pow_succ'] at this
    · rw [Nat.blt_eq] at hc
      exfalso
      have : w ≤ w * p ^ e := Nat.le_mul_of_pos_right w (pow_pos hp e)
      omega

theorem walk_sound (Rb L : ℕ) (T : ℕ → ℕ → Bool) (hL : L < 2 ^ 64) :
    ∀ (l : List ℕ), l.IsChain (· < ·) → (∀ p ∈ l, p.Prime) → ∀ v r, 0 < v → 0 < r →
      walk Rb L T l v r = true →
      ∀ m, 0 < m → (∀ q ∈ m.primeFactors, q ∈ l) → v * m ≤ L → r * rad m < Rb →
        T (v * m) (r * rad m) = true := by
  intro l
  induction l with
  | nil =>
    intro _ _ v r _ _ h m hm hq _ _
    have hm1 : m = 1 := by
      rcases Nat.primeFactors_eq_empty.mp (Finset.eq_empty_of_forall_notMem
        (fun q hq' => by simpa using hq q hq')) with h0 | h1
      · omega
      · exact h1
    subst hm1
    simpa [walk, rad_one] using h
  | cons p ps ih =>
    intro hch hpr v r hv hr h m hm hq hvm hrm
    have hpp : p.Prime := hpr p (by simp)
    have hpw : List.Pairwise (· < ·) (p :: ps) := List.isChain_iff_pairwise.mp hch
    have hlt : ∀ q ∈ ps, p < q := fun q hq => List.rel_of_pairwise_cons hpw hq
    have hch' : ps.IsChain (· < ·) := hch.tail
    have hpr' : ∀ q ∈ ps, q.Prime := fun q hq => hpr q (by simp [hq])
    -- m = p^e * m' with p ∤ m'
    set e := m.factorization p with he
    set m' := m / p ^ e with hm'
    have hmd : p ^ e * m' = m := Nat.ordProj_mul_ordCompl_eq_self m p
    have hm'0 : 0 < m' := Nat.ordCompl_pos p (by omega)
    have hnd : ¬ p ∣ m' := Nat.not_dvd_ordCompl hpp (by omega)
    have hcop : Nat.Coprime (p ^ e) m' :=
      Nat.Coprime.pow_left e ((Nat.Prime.coprime_iff_not_dvd hpp).mpr hnd)
    have hq' : ∀ q ∈ m'.primeFactors, q ∈ ps := by
      intro q hqm
      have hqm2 : q ∈ m.primeFactors := by
        rw [← hmd]
        exact Nat.mem_primeFactors.mpr ⟨Nat.prime_of_mem_primeFactors hqm,
          Dvd.dvd.mul_left (Nat.dvd_of_mem_primeFactors hqm) _, by omega⟩
      rcases List.mem_cons.mp (hq q hqm2) with h1 | h1
      · subst h1; exact absurd (Nat.dvd_of_mem_primeFactors hqm) hnd
      · exact h1
    have hradm : rad m = rad (p ^ e) * rad m' := by rw [← hmd, rad_mul_coprime hcop]
    unfold walk at h
    cases hc : (Nat.ble Rb (r * p) || Nat.blt L (v * p))
    · simp only [hc, Bool.cond_false, Bool.and_eq_true] at h
      rcases Nat.eq_zero_or_pos e with he0 | he0
      · -- p does not divide m
        have hmm : m' = m := by rw [← hmd, he0, pow_zero, one_mul]
        rw [← hmm]
        exact ih hch' hpr' v r hv hr h.1 m' hm'0 hq' (by rw [hmm]; exact hvm)
          (by rw [hmm]; exact hrm)
      · have hrp : rad (p ^ e) = p := rad_prime_pow hpp (by omega)
        have hpe : p ^ e ≤ L := le_trans (Nat.le_mul_of_pos_left _ hv)
          (le_trans (Nat.mul_le_mul_left v (Nat.le_of_dvd hm ⟨m', hmd.symm⟩)) hvm)
        have heL : e - 1 < 64 := by
          have h2 : 2 ^ e ≤ p ^ e := Nat.pow_le_pow_left hpp.two_le e
          have : 2 ^ e < 2 ^ 64 := lt_of_le_of_lt (le_trans h2 hpe) hL
          have := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).mp this
          omega
        have hw : v * p * p ^ (e - 1) = v * p ^ e := by
          rw [mul_assoc, ← pow_succ']; congr 2; omega
        have hle : v * p * p ^ (e - 1) ≤ L := by
          rw [hw]
          exact le_trans (Nat.mul_le_mul_left v (Nat.le_of_dvd hm ⟨m', hmd.symm⟩)) hvm
        have hf := pows_sound _ p L hpp.pos 64 (v * p) h.2 (e - 1) heL hle
        rw [hw] at hf
        have := ih hch' hpr' (v * p ^ e) (r * p) (Nat.mul_pos hv (pow_pos hpp.pos e))
          (Nat.mul_pos hr hpp.pos) hf m' hm'0 hq'
          (by rw [mul_assoc, hmd]; exact hvm)
          (by rw [hradm, hrp] at hrm; rw [mul_assoc]; exact hrm)
        rwa [mul_assoc, hmd, mul_assoc, ← hrp, ← hradm] at this
    · simp only [hc, Bool.cond_true] at h
      simp only [Bool.or_eq_true, Nat.ble_eq, Nat.blt_eq] at hc
      -- every prime factor q of m has q ≥ p, so m = 1
      have hm1 : m = 1 := by
        by_contra hne
        have hq0 := Nat.minFac_prime hne
        have hqm : m.minFac ∈ m.primeFactors :=
          Nat.mem_primeFactors.mpr ⟨hq0, Nat.minFac_dvd m, by omega⟩
        have hpq : p ≤ m.minFac := by
          rcases List.mem_cons.mp (hq _ hqm) with h1 | h1
          · omega
          · exact (hlt _ h1).le
        rcases hc with hc | hc
        · have := le_rad hqm
          have : r * p ≤ r * rad m := Nat.mul_le_mul_left r (le_trans hpq this)
          omega
        · have := Nat.minFac_le hm
          have : v * p ≤ v * m := Nat.mul_le_mul_left v (le_trans hpq this)
          omega
      subst hm1
      simpa [rad_one] using h

/-! ## Prime list checks -/

/-- `noDiv q k d`: no divisor of q in [d, √q] (fuel k). -/
def noDiv (q : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | k + 1, d => bif Nat.blt q (d * d) then true else Nat.blt 0 (q % d) && noDiv q k (d + 1)

theorem noDiv_sound (q : ℕ) : ∀ k d, noDiv q k d = true →
    ∀ m, d ≤ m → m * m ≤ q → ¬ m ∣ q := by
  intro k
  induction k with
  | zero => intro d h; simp [noDiv] at h
  | succ k ih =>
    intro d h m hdm hmq
    unfold noDiv at h
    cases hc : Nat.blt q (d * d)
    · simp only [hc, Bool.cond_false, Bool.and_eq_true, Nat.blt_eq] at h
      rcases Nat.eq_or_lt_of_le hdm with h1 | h1
      · subst h1; intro hd; have := Nat.mod_eq_zero_of_dvd hd; omega
      · exact ih (d + 1) h.2 m h1 hmq
    · rw [Nat.blt_eq] at hc
      have := Nat.mul_le_mul hdm hdm
      omega

theorem prime_of_noDiv {q : ℕ} (h2 : 2 ≤ q) (h : noDiv q q 2 = true) : q.Prime := by
  by_contra hnp
  have hm := Nat.minFac_prime (show q ≠ 1 by omega)
  have hsq := Nat.minFac_sq_le_self (by omega) hnp
  rw [pow_two] at hsq
  exact noDiv_sound q q 2 h _ hm.two_le hsq (Nat.minFac_dvd q)

/-- `hasDiv q k d`: some divisor of q in [d, √q] (fuel k). -/
def hasDiv (q : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | k + 1, d => bif Nat.blt q (d * d) then false else Nat.beq (q % d) 0 || hasDiv q k (d + 1)

theorem not_prime_of_hasDiv (q : ℕ) : ∀ k d, 2 ≤ d → hasDiv q k d = true → ¬ q.Prime := by
  intro k
  induction k with
  | zero => intro d _ h; simp [hasDiv] at h
  | succ k ih =>
    intro d hd h hq
    unfold hasDiv at h
    cases hc : Nat.blt q (d * d)
    · simp only [hc, Bool.cond_false, Bool.or_eq_true, Nat.beq_eq] at h
      have hc : d * d ≤ q := by
        by_contra h'
        have h'' : Nat.blt q (d * d) = true := by rw [Nat.blt_eq]; omega
        rw [h''] at hc; exact Bool.noConfusion hc
      rcases h with h | h
      · have hdq : d ∣ q := Nat.dvd_of_mod_eq_zero h
        rcases hq.eq_one_or_self_of_dvd d hdq with h1 | h1
        · omega
        · subst h1
          have : d * 2 ≤ d * d := Nat.mul_le_mul_left d hd
          omega
      · exact ih (d + 1) (by omega) h hq
    · simp [hc] at h

def isComp (q : ℕ) : Bool := Nat.blt q 2 || hasDiv q q 2

theorem not_prime_of_isComp {q : ℕ} (h : isComp q = true) : ¬ q.Prime := by
  simp only [isComp, Bool.or_eq_true, Nat.blt_eq] at h
  rcases h with h | h
  · intro hp; have := hp.two_le; omega
  · exact not_prime_of_hasDiv q q 2 le_rfl h

/-- `cover l q k`: every prime in [q, q+k) is in the sorted list `l`. -/
def cover : List ℕ → ℕ → ℕ → Bool
  | _, _, 0 => true
  | [], q, k + 1 => isComp q && cover [] (q + 1) k
  | p :: l, q, k + 1 => bif Nat.beq p q then cover l (q + 1) k else isComp q && cover (p :: l) (q + 1) k

theorem cover_sound : ∀ k (l : List ℕ) q, cover l q k = true →
    ∀ m, q ≤ m → m < q + k → m.Prime → m ∈ l := by
  intro k
  induction k with
  | zero => intro l q _ m h1 h2; omega
  | succ k ih =>
    intro l q h m h1 h2 hm
    rcases l with _ | ⟨p, l⟩
    · simp only [cover, Bool.and_eq_true] at h
      rcases Nat.eq_or_lt_of_le h1 with h3 | h3
      · subst h3; exact absurd hm (not_prime_of_isComp h.1)
      · exact ih [] (q + 1) h.2 m h3 (by omega) hm
    · unfold cover at h
      cases hc : Nat.beq p q
      · simp only [hc, Bool.cond_false, Bool.and_eq_true] at h
        rcases Nat.eq_or_lt_of_le h1 with h3 | h3
        · subst h3; exact absurd hm (not_prime_of_isComp h.1)
        · exact ih (p :: l) (q + 1) h.2 m h3 (by omega) hm
      · simp only [hc, Bool.cond_true] at h
        rw [Nat.beq_eq] at hc
        rcases Nat.eq_or_lt_of_le h1 with h3 | h3
        · subst h3; subst hc; simp
        · exact List.mem_cons_of_mem _ (ih l (q + 1) h m h3 (by omega) hm)

def allPrime : List ℕ → Bool
  | [] => true
  | p :: l => Nat.ble 2 p && noDiv p p 2 && allPrime l

theorem allPrime_sound : ∀ l : List ℕ, allPrime l = true → ∀ p ∈ l, p.Prime
  | [], _, p, hp => by simp at hp
  | q :: l, h, p, hp => by
    simp only [allPrime, Bool.and_eq_true, Nat.ble_eq] at h
    rcases List.mem_cons.mp hp with h1 | h1
    · subst h1; exact prime_of_noDiv h.1.1 h.1.2
    · exact allPrime_sound l h.2 p h1

theorem sqf_prod : ∀ l : List ℕ, List.Pairwise (· < ·) l → (∀ p ∈ l, p.Prime) →
    Squarefree l.prod
  | [], _, _ => by simp
  | p :: l, hpw, hpr => by
    rw [List.prod_cons]
    have hp : p.Prime := hpr p (by simp)
    have hlt : ∀ q ∈ l, p < q := fun q hq => List.rel_of_pairwise_cons hpw hq
    have ih := sqf_prod l hpw.of_cons (fun q hq => hpr q (by simp [hq]))
    refine Nat.squarefree_mul_iff.mpr ⟨?_, (Nat.prime_iff.mp hp).squarefree, ih⟩
    refine (Nat.Prime.coprime_iff_not_dvd hp).mpr (fun hd => ?_)
    obtain ⟨q, hq, hpq⟩ := (Prime.dvd_prod_iff (Nat.prime_iff.mp hp)).mp hd
    have := (Nat.prime_dvd_prime_iff_eq hp (hpr q (by simp [hq]))).mp hpq
    have := hlt q hq
    omega

/-! ## The bounded theorem from the certificate -/

theorem no_solution {Pl : List ℕ} {M Rb N : ℕ}
    (hch : Pl.IsChain (· < ·)) (hpr : allPrime Pl = true) (hcov : cover Pl 0 Rb = true)
    (hMe : M = Pl.prod) (hR : 2 * (N + 2) ≤ Rb * Rb * Rb) (hL : N + 2 < 2 ^ 64)
    (hw : walk Rb (N + 2) (tst M (Rb * Rb * Rb)) Pl 1 1 = true)
    {x y : ℕ} (hxy : x < y) (hy : y ≤ N)
    (h0 : x.primeFactors = y.primeFactors) (h1 : (x + 1).primeFactors = (y + 1).primeFactors)
    (h2 : (x + 2).primeFactors = (y + 2).primeFactors) : False := by
  have hP := allPrime_sound Pl hpr
  have hC : ∀ q, q.Prime → q < Rb → q ∈ Pl := fun q hq hlt =>
    cover_sound Rb Pl 0 hcov q (Nat.zero_le _) (by omega) hq
  have hM : Squarefree M := hMe ▸ sqf_prod Pl (List.isChain_iff_pairwise.mp hch) hP
  have hMc : ∀ q, q.Prime → q < Rb → q ∣ M := fun q hq hlt => hMe ▸ List.dvd_prod (hC q hq hlt)
  -- x = 0 forces y = 1, and then rad(1) ≠ rad(2)
  rcases Nat.eq_zero_or_pos x with rfl | hx0
  · have hy0 : y.primeFactors = ∅ := by rw [← h0, Nat.primeFactors_zero]
    rcases Nat.primeFactors_eq_empty.mp hy0 with h | h
    · omega
    · subst h
      have h2' : (2 : ℕ).primeFactors = ∅ := by
        rw [show (2 : ℕ) = 1 + 1 from rfl, ← h1, zero_add, Nat.primeFactors_one]
      rw [Nat.prime_two.primeFactors] at h2'
      exact Finset.singleton_ne_empty 2 h2'
  -- candidate case: some n = y + i has rad(n)^3 < 2n
  have cand : ∀ i, i < 3 → rad (y + i) * rad (y + i) * rad (y + i) < 2 * (y + i) → False := by
    intro i hi hlt
    set n := y + i with hn
    have hrad : rad n < Rb := by
      by_contra hge
      push Not at hge
      have := Nat.mul_le_mul (Nat.mul_le_mul hge hge) hge
      omega
    have hq : ∀ q ∈ n.primeFactors, q ∈ Pl := fun q hqn =>
      hC q (Nat.prime_of_mem_primeFactors hqn) (lt_of_le_of_lt (le_rad hqn) hrad)
    have ht := walk_sound Rb (N + 2) _ hL Pl hch hP 1 1 (by norm_num) (by norm_num) hw n
      (by omega) hq (by omega) (by omega)
    simp only [one_mul] at ht
    simp only [tst, Bool.or_eq_true, Bool.and_eq_true, Nat.ble_eq] at ht
    rcases ht with ht | ⟨⟨t0, t1⟩, t2⟩
    · omega
    · have hok : okY M (Rb * Rb * Rb) y = true := by
        interval_cases i
        · simpa [hn] using t0
        · rcases t1 with t1 | t1
          · omega
          · simpa [hn] using t1
        · rcases t2 with t2 | t2
          · omega
          · simpa [hn] using t2
      exact no_sol_of_okY hM hMc le_rfl hx0 hxy hok h0 h1 h2
  -- otherwise every radical is large: sieve lemma
  have r0 : 2 * y ≤ rad y * rad y * rad y := by
    by_contra h; push Not at h; exact cand 0 (by norm_num) (by simpa using h)
  have r1 : 2 * (y + 1) ≤ rad (y + 1) * rad (y + 1) * rad (y + 1) := by
    by_contra h; push Not at h; exact cand 1 (by norm_num) h
  have r2 : 2 * (y + 2) ≤ rad (y + 2) * rad (y + 2) * rad (y + 2) := by
    by_contra h; push Not at h; exact cand 2 (by norm_num) h
  have hgt := lcm3_gt (by omega) (rad_dvd y) (rad_dvd (y + 1)) (rad_dvd (y + 2)) r0 r1 r2
  have e0 : rad y ∣ y - x := by simpa using rad_dvd_sub (i := 0) hxy (by simpa using h0)
  have e1 := rad_dvd_sub (i := 1) hxy h1
  have e2 := rad_dvd_sub (i := 2) hxy h2
  have hl := Nat.lcm_dvd (Nat.lcm_dvd e0 e1) e2
  have := Nat.le_of_dvd (by omega) hl
  omega

theorem bounded {Pl : List ℕ} {M Rb N : ℕ}
    (hch : Pl.IsChain (· < ·)) (hpr : allPrime Pl = true) (hcov : cover Pl 0 Rb = true)
    (hMe : M = Pl.prod) (hR : 2 * (N + 2) ≤ Rb * Rb * Rb) (hL : N + 2 < 2 ^ 64)
    (hw : walk Rb (N + 2) (tst M (Rb * Rb * Rb)) Pl 1 1 = true)
    (x y : ℕ) (hxy : x ≠ y) (hx : x ≤ N) (hy : y ≤ N) :
    ¬ (x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors
      ∧ (x + 2).primeFactors = (y + 2).primeFactors) := by
  rintro ⟨h0, h1, h2⟩
  rcases Nat.lt_or_gt_of_ne hxy with h | h
  · exact no_solution hch hpr hcov hMe hR hL hw h hy h0 h1 h2
  · exact no_solution hch hpr hcov hMe hR hL hw h hx h0.symm h1.symm h2.symm

/-! ## Small instance: N = 10^6 (Rb = 127) -/

def P127 : List ℕ := [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67,
  71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113]

theorem erdos_850_le_ten_pow_6 : ∀ x y : ℕ, x ≠ y → x ≤ 10 ^ 6 → y ≤ 10 ^ 6 →
    ¬ (x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors
      ∧ (x + 2).primeFactors = (y + 2).primeFactors) :=
  bounded (Pl := P127) (M := P127.prod) (Rb := 127) (by decide) (by decide +kernel)
    (by decide +kernel) rfl (by norm_num) (by norm_num) (by decide +kernel)

end Erdos850Smart

#print axioms Erdos850Smart.erdos_850_le_ten_pow_6
