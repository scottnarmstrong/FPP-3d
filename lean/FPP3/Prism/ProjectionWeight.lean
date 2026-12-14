module

public import FPP3.Prism.NormalTelescope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exposing a prescribed spatial set down to a chosen variance
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {p s : ℝ}

noncomputable def projectionLeft (S : Set ι) (p : ℝ) : ι → ℝ :=
  S.indicator (fun _ => √(1-p))

noncomputable def projectionRight (S : Set ι) (p : ℝ) : ι → ℝ :=
  S.indicator (fun _ => √p) + Sᶜ.indicator 1

omit [Fintype ι] in
theorem projection_unit (S : Set ι) (hp : 0 ≤ p) (hp' : p ≤ 1) (i : ι) :
    projectionLeft S p i^2 + projectionRight S p i^2 = 1 := by
  by_cases hi : i ∈ S
  · simp [projectionLeft,projectionRight,hi,sq_sqrt hp,sq_sqrt (sub_nonneg.mpr hp')]
  simp [projectionLeft,projectionRight,hi]

omit [Fintype ι] in
theorem projection_transition (h : S ⊆ T) (hs : s < 1) (p : ℝ) (i : ι) :
    projectionLeft T s i * projectionLeft S (bridgeStep p s) i = projectionLeft S p i := by
  by_cases hi : i ∈ S
  · simp only [projectionLeft,Set.indicator_of_mem hi,Set.indicator_of_mem (h hi)]
    exact (bridgeStep_factors hs).1
  simp [projectionLeft,hi]

omit [Fintype ι] in
theorem projection_residual (h : S ⊆ T) (hs : s < 1) (p : ℝ) (i : ι) :
    projectionLeft T s i * projectionRight S (bridgeStep p s) i =
      S.indicator (fun _ => √(p-s)) i + (T \ S).indicator (fun _ => √(1-s)) i := by
  by_cases hi : i ∈ S
  · simpa [projectionLeft,projectionRight,hi,h hi] using (bridgeStep_factors (p := p) hs).2
  by_cases hj : i ∈ T <;> simp [projectionLeft,projectionRight,hi,hj]

omit [Fintype ι] in
theorem normalMix_zero (S : Set ι) (x y : ι → ℝ) :
    normalMix (projectionLeft S 0) (projectionRight S 0) x y = gaussianSplice S x y := by
  funext i
  by_cases hi : i ∈ S <;> simp [normalMix,projectionLeft,projectionRight,gaussianSplice,hi]

theorem normalAverage_splice (S : Set ι) (F : (ι → ℝ) → ℝ) :
    normalAverage (projectionLeft S 0) (projectionRight S 0) F = spliceAverage S F := by
  funext x
  simp only [normalAverage,normalMix_zero,spliceAverage]

theorem normalAverage_projected_unit (S : Set ι) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hq : UnitLikelihood q) :
    normalAverage (projectionLeft S p) (projectionRight S p) q =
      spliceAverage S (normalAverage (fun _ => √(1-p)) (fun _ => √p) q) := by
  rw [← normalAverage_splice]
  refine (normalAverage_comp_unit ?_ (projection_unit S le_rfl zero_le_one)
    (projection_unit S hp hp') ?_ hq).symm
  · intro i
    rw [sq_sqrt hp,sq_sqrt (sub_nonneg.mpr hp')]
    ring
  intro i
  by_cases hi : i ∈ S <;> simp [projectionLeft,hi]

end FPP3
