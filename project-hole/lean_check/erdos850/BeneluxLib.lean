import Erdos850SmartLib

/-!
# Benelux pairs: the reductions behind the census (general, no computation)

Two pairs x < y are *Benelux pairs* if
* kind 1 (OEIS A343101): `x` and `y`, `x+1` and `y+1` have the same sets of prime factors;
* kind 2 (OEIS A088966): `x` and `y+1`, `x+1` and `y` have the same sets of prime factors.

Both kinds force the product `rad y * rad (y+1)` to be small:
* kind 1: `rad y * rad (y+1) ∣ y - x`, so `rad y * rad (y+1) < y`;
* kind 2: `rad y * rad (y+1) ∣ x + y + 1`, so `rad y * rad (y+1) ≤ 2 y`.
Hence one of `y`, `y+1` has radical squared at most `2 n`, which is what the census enumerates.
-/

namespace Erdos850Smart

theorem coprime_rad_succ (y : ℕ) : Nat.Coprime (rad y) (rad (y + 1)) :=
  Nat.Coprime.of_dvd (rad_dvd y) (rad_dvd (y + 1)) (by simp)

theorem benelux1_bound {x y : ℕ} (hxy : x < y)
    (h0 : (x).primeFactors = (y).primeFactors) (h1 : (x + 1).primeFactors = (y + 1).primeFactors) :
    rad y * rad (y + 1) ≤ y - x := by
  have a : rad y ∣ y - x := by simpa using rad_dvd_sub (i := 0) hxy (by simpa using h0)
  have b : rad (y + 1) ∣ y - x := rad_dvd_sub (i := 1) hxy h1
  exact Nat.le_of_dvd (by omega) ((coprime_rad_succ y).mul_dvd_of_dvd_of_dvd a b)

theorem benelux2_bound {x y : ℕ} (hxy : x < y)
    (h0 : (x).primeFactors = (y + 1).primeFactors) (h1 : (x + 1).primeFactors = (y).primeFactors) :
    rad y * rad (y + 1) ≤ 2 * y := by
  have hr0 : rad (y + 1) = rad x := by unfold rad; rw [h0]
  have hr1 : rad y = rad (x + 1) := by unfold rad; rw [h1]
  have hP : rad (y + 1) ∣ x + y + 1 := by
    have h2 : rad (y + 1) ∣ x := by rw [hr0]; exact rad_dvd x
    have h3 : rad (y + 1) ∣ y + 1 := rad_dvd _
    have := Nat.dvd_add h2 h3
    rwa [show x + (y + 1) = x + y + 1 by omega] at this
  have hQ : rad y ∣ x + y + 1 := by
    have h2 : rad y ∣ x + 1 := by rw [hr1]; exact rad_dvd _
    have h3 : rad y ∣ y := rad_dvd y
    have := Nat.dvd_add h2 h3
    rwa [show x + 1 + y = x + y + 1 by omega] at this
  have := Nat.le_of_dvd (by omega) ((coprime_rad_succ y).mul_dvd_of_dvd_of_dvd hQ hP)
  omega

/-- Census: if `rad y * rad (y+1) ≤ 2 y`, one of the two numbers has `rad n ^ 2 ≤ 2 n`. -/
theorem census_candidate {y : ℕ} (h : rad y * rad (y + 1) ≤ 2 * y) :
    rad y * rad y ≤ 2 * y ∨ rad (y + 1) * rad (y + 1) ≤ 2 * (y + 1) := by
  by_contra hc
  rw [not_or, not_le, not_le] at hc
  obtain ⟨h1, h2⟩ := hc
  have h3 : 2 * y * (2 * (y + 1)) < rad y * rad y * (rad (y + 1) * rad (y + 1)) :=
    Nat.mul_lt_mul'' h1 h2
  have h4 : rad y * rad y * (rad (y + 1) * rad (y + 1))
      = (rad y * rad (y + 1)) * (rad y * rad (y + 1)) := by ring
  have h5 : (rad y * rad (y + 1)) * (rad y * rad (y + 1)) ≤ 2 * y * (2 * y) :=
    Nat.mul_le_mul h h
  have h6 : 2 * y * (2 * y) ≤ 2 * y * (2 * (y + 1)) :=
    Nat.mul_le_mul_left _ (by omega)
  omega

/-! ## The two infinite families are Benelux pairs (all k, not a finite check) -/

/-- Kind 2 family (OEIS A088966): `x = 2^k + 1`, `y = 2^k (2^k + 2)` for `k = j + 1 ≥ 1`. -/
theorem family2 (j : ℕ) :
    let x := 2 ^ (j + 1) + 1
    let y := 2 ^ (j + 2) * (2 ^ j + 1)
    x < y ∧ x.primeFactors = (y + 1).primeFactors ∧ (x + 1).primeFactors = y.primeFactors := by
  intro x y
  have hpos : 0 < 2 ^ j := by positivity
  have hxy : x < y := by
    simp only [x, y]
    have h1 : 2 ^ (j + 1) = 2 * 2 ^ j := by ring
    have h2 : 2 ^ (j + 2) = 4 * 2 ^ j := by ring
    rw [h1, h2]
    nlinarith
  have hy1 : y + 1 = x ^ 2 := by
    simp only [x, y]
    have h1 : 2 ^ (j + 1) = 2 * 2 ^ j := by ring
    have h2 : 2 ^ (j + 2) = 4 * 2 ^ j := by ring
    rw [h1, h2]; ring
  have hx1 : x + 1 = 2 * (2 ^ j + 1) := by simp only [x]; ring
  have hy : y = 2 ^ (j + 2) * (2 ^ j + 1) := rfl
  refine ⟨hxy, ?_, ?_⟩
  · rw [hy1, Nat.primeFactors_pow _ (by norm_num)]
  · rw [hx1, hy, Nat.primeFactors_mul (by norm_num) (by omega), Nat.primeFactors_mul (by positivity) (by omega),
      Nat.primeFactors_pow _ (by norm_num)]

/-- Kind 1 family (OEIS A343101): `x = 2^k − 2`, `y = 2^k (2^k − 2)` for `k = j + 2 ≥ 2`.
Written with `m = 2^(j+1) − 1`. -/
theorem family1 (j : ℕ) :
    let m := 2 ^ (j + 1) - 1
    let x := 2 * m
    let y := 2 ^ (j + 3) * m
    1 ≤ x ∧ x < y ∧ x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors := by
  intro m x y
  have hc : 2 ≤ 2 ^ (j + 1) := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (j + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hm : 2 ^ (j + 1) = m + 1 := by simp only [m]; omega
  have hm1 : 1 ≤ m := by omega
  have h3 : 2 ^ (j + 3) = 4 * (m + 1) := by rw [← hm]; ring
  have hy : y = 4 * (m + 1) * m := by simp only [y]; rw [h3]
  refine ⟨by simp only [x]; omega, ?_, ?_, ?_⟩
  · rw [hy]; simp only [x]; nlinarith
  · have : y = 2 ^ (j + 3) * m := rfl
    simp only [x]
    rw [this, Nat.primeFactors_mul (by norm_num) (by omega), Nat.primeFactors_mul (by positivity) (by omega),
      Nat.primeFactors_pow _ (by norm_num)]
  · have hx : x + 1 = 2 * m + 1 := rfl
    have hy1 : y + 1 = (2 * m + 1) ^ 2 := by rw [hy]; ring
    rw [hx, hy1, Nat.primeFactors_pow _ (by norm_num)]

end Erdos850Smart

#print axioms Erdos850Smart.benelux1_bound
#print axioms Erdos850Smart.benelux2_bound
#print axioms Erdos850Smart.census_candidate
#print axioms Erdos850Smart.family1
#print axioms Erdos850Smart.family2
