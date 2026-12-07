import Mathlib
import OAI.Geometry.SmoothPoincare

universe u

namespace IndependentCheck
open scoped Manifold ContDiff ContinuousMap

local notation "ℝ^" n:65 => EuclideanSpace ℝ (Fin n)

local macro:max "𝕊" noWs n:superscript(term) : term =>
  `(Metric.sphere (0 : EuclideanSpace ℝ (Fin ($(⟨n.raw[0]⟩) + 1))) 1)

/-- Every Hausdorff smooth manifold of dimension `n` homotopy equivalent to the
standard sphere is diffeomorphic to it. -/
def SmoothConjectureFor (n : ℕ) : Prop :=
  ∀ (M : Type u) [TopologicalSpace M] [T2Space M] [ChartedSpace (ℝ^n) M]
    [IsManifold (𝓡 n) ∞ M], M ≃ₕ 𝕊ⁿ → Nonempty (M ≃ₘ⟮𝓡 n, 𝓡 n⟯ 𝕊ⁿ)

/-- Statement copied verbatim from the challenge file; proof term taken from OpenAI's solution. -/
theorem smooth_dimension_four_false : ¬ SmoothConjectureFor.{u} 4 :=
  OAI.Geometry.SmoothPoincare.smooth_dimension_four_false

end IndependentCheck

#print axioms IndependentCheck.smooth_dimension_four_false
#print axioms OAI.Geometry.SmoothPoincare.smooth_dimension_four_false
#check @OAI.Yamabe.exotic_four_sphere_exists
