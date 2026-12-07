/-
Безусловная сходимость рядов Флинта–Хиллса и Куксона–Хиллса — точные формулировки
Formal Conjectures (FormalConjectures/Wikipedia/FlintCooksonHills.lean, commit 599cfdfc),
где Куксон–Хиллс помечен `research open`.

Собирается внутри проекта `lab.py lean … PiExponent.json` (решение OpenAI для μ(π) = 2):
  LabCheck/CooksonHills.lean      — копия lean_check/CooksonHills.lean (Флинт ⇒ Куксон, только Mathlib)
  LabCheck/CooksonHillsFull.lean  — этот файл
-/
import OAI.NumberTheory.PiExponent.Main
import LabCheck.CooksonHills

namespace FlintCooksonHills

theorem flint_hills_series_converges :
    Summable (fun n : ℕ =>
      1 / ((((n + 1) : ℝ)^3) * (Real.sin (n + 1)^2))) := by
  simpa using OAI.PiExponent.flint_hills_summable

theorem cookson_hills_series_converges :
    Summable (fun n : ℕ =>
      1 / ((((n + 1) : ℝ)^3) * (Real.cos (n + 1)^2))) :=
  CooksonHills.cookson_of_flint
    (OAI.PiExponent.flintHills_summable_of_eventual_lower_bound
      OAI.PiExponent.pi_eventual_lower_bound)

end FlintCooksonHills

#print axioms FlintCooksonHills.flint_hills_series_converges
#print axioms FlintCooksonHills.cookson_hills_series_converges
