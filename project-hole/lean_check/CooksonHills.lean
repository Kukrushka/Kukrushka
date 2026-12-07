/-
Ряд Куксона–Хиллса Σ 1/(n³ cos² n) сходится, если сходится ряд Флинта–Хиллса Σ 1/(n³ sin² n).

Идея: sin 2x = 2 sin x cos x и sin² x ≤ 1, поэтому sin²(2x) ≤ 4 cos² x, и
  1/(x³ cos² x) ≤ 4/(x³ sin²(2x)) = 32/((2x)³ sin²(2x)).
Справа — член ряда Флинта–Хиллса с номером 2x, так что ряд Куксона–Хиллса мажорируется
подрядом ряда Флинта–Хиллса, умноженным на 32. Здесь нужен только Mathlib.
-/
import Mathlib

namespace CooksonHills

theorem sin_nat_ne_zero {m : ℕ} (hm : 0 < m) : Real.sin (m : ℝ) ≠ 0 := by
  rw [Real.sin_ne_zero_iff]
  intro k
  by_cases hk : k = 0
  · simpa only [hk, Int.cast_zero, zero_mul, ne_eq, eq_comm, Nat.cast_eq_zero] using hm.ne'
  · simpa only [Int.cast_natCast] using (irrational_pi.intCast_mul hk).ne_int (m : ℤ)

/-- Член ряда Куксона–Хиллса не больше 32 × член ряда Флинта–Хиллса с номером 2(n+1). -/
theorem term_le (n : ℕ) :
    1 / ((((n + 1) : ℝ)) ^ 3 * Real.cos (n + 1) ^ 2) ≤
      32 * (1 / ((((2 * (n + 1) : ℕ)) : ℝ) ^ 3 * Real.sin ((2 * (n + 1) : ℕ) : ℝ) ^ 2)) := by
  have hcast : (((2 * (n + 1) : ℕ)) : ℝ) = 2 * ((n : ℝ) + 1) := by push_cast; ring
  rw [hcast]
  generalize hx : (n : ℝ) + 1 = x
  have hxpos : 0 < x := by rw [← hx]; positivity
  have hs : Real.sin (2 * x) ≠ 0 := by
    have h := sin_nat_ne_zero (m := 2 * (n + 1)) (by omega)
    rwa [hcast, hx] at h
  have hs2 : 0 < Real.sin (2 * x) ^ 2 := by positivity
  have hdouble : Real.sin (2 * x) ^ 2 = 4 * Real.sin x ^ 2 * Real.cos x ^ 2 := by
    rw [Real.sin_two_mul]; ring
  have hsin_le : Real.sin x ^ 2 ≤ 1 := Real.sin_sq_le_one x
  have hc : Real.sin (2 * x) ^ 2 ≤ 4 * Real.cos x ^ 2 := by
    rw [hdouble]; nlinarith [sq_nonneg (Real.cos x)]
  have hcpos : 0 < Real.cos x ^ 2 := by linarith
  have hx3 : 0 < x ^ 3 := by positivity
  rw [mul_one_div, div_le_div_iff₀ (mul_pos hx3 hcpos) (mul_pos (by positivity) hs2)]
  have h8 : (2 * x) ^ 3 = 8 * x ^ 3 := by ring
  rw [h8]
  nlinarith [mul_le_mul_of_nonneg_left hc hx3.le]

/-- Флинт–Хиллс ⇒ Куксон–Хиллс (формулировка Куксона–Хиллса — как в Formal Conjectures). -/
theorem cookson_of_flint
    (h : Summable (fun n : ℕ => 1 / ((n : ℝ) ^ 3 * Real.sin n ^ 2))) :
    Summable (fun n : ℕ => 1 / ((((n + 1) : ℝ) ^ 3) * (Real.cos (n + 1) ^ 2))) := by
  have hinj : Function.Injective (fun n : ℕ => 2 * (n + 1)) := by
    intro a b hab; simp only at hab; omega
  have hg := (h.comp_injective hinj).mul_left 32
  exact Summable.of_nonneg_of_le (fun n => by positivity) (fun n => term_le n) hg

end CooksonHills

#print axioms CooksonHills.cookson_of_flint
