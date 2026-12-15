module

public import FPP3.Prism.NestedGap
public import FPP3.Prism.SelectedProfile
public import FPP3.Prism.NormalCorrelation
public import FPP3.Prism.WindowInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weighted variance charge for each record likelihood
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {β : Type*} [Fintype β] {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β}
variable {M L θ α t n : ℝ} {j k : ℕ}


theorem innovation_nested_gap (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hα : 0 < α) (hα' : α ≤ 1) (hq : UnitLikelihood q) (t n : ℝ) (j k : ℕ)
    (w : WhiteNoiseConfig (Pt 2)) {F : (ι → ℝ) → ℝ}
    (hL : 0 ≤ L) (hf : NestedLip L (windowSchedule C t n j k 0) F)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*L)) ≤ 1 / 12) :
    |innovationGap U C A (α*exposureVariance k) q w F| ≤
      weightedExposure (windowInformation U C A α q t n j k 0 w) / θ +
      2*θ*(bridgeLikelihood U C A (α*exposureVariance k) q w *
        testEnergy (windowSchedule C t n j k 0) F) := by
  have hh := nested_gap (fun l => windowSchedule_mono C t n j k 0 (Nat.le_succ l))
    (terminalLikelihood_unit U C A (α*exposureVariance k) hq w) hL hf hθ hs
  have he : projectedEntropy (windowSchedule C t n j k 0) (remainingSchedule 0)
      (terminalLikelihood U C A (α*exposureVariance k) q w) =
        windowInformation U C A α q t n j k 0 w :=
    funext (windowSchedule_information hU C A hα hα' hq w t n j k 0)
  rw [he,mul_assoc (2*θ),mul_comm (testEnergy _ _)] at hh
  exact hh

theorem integrated_nested_gap [IsProbabilityMeasure μ] (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hα : 0 < α) (hα' : α ≤ 1) (hq : UnitLikelihood q) (t n : ℝ) (j k : ℕ)
    {F : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}
    (hm : Measurable (Function.uncurry F)) (hL : 0 ≤ L)
    (hf : ∀ w, NestedLip L (windowSchedule C t n j k 0) (F w))
    (hb : ∀ w x, |F w x| ≤ M)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*L)) ≤ 1 / 12) :
    (∫ w, |innovationGap U C A (α*exposureVariance k) q w (F w)| ∂μ) ≤
      (∫ w, weightedExposure (windowInformation U C A α q t n j k 0 w) ∂μ) / θ +
      2*θ*(∫ w, bridgeLikelihood U C A (α*exposureVariance k) q w *
        testEnergy (windowSchedule C t n j k 0) (F w) ∂μ) := by
  have hi := weighted_window_integrable (μ := μ) U C A α hq t n j k 0
  have he := likelihood_mul_integrable (P := μ) (bridgeLikelihood_unit U C A (α*exposureVariance k) hq)
    (integrable_testEnergy hm hL hf hb)
  rw [← integral_div,← integral_const_mul,← integral_add (hi.div_const θ) (he.const_mul (2*θ))]
  exact integral_mono_of_nonneg (ae_of_all _ fun _ => abs_nonneg _)
    ((hi.div_const θ).add (he.const_mul (2*θ)))
    (ae_of_all _ fun w => innovation_nested_gap hU C A hα hα' hq t n j k w hL (hf w) hθ hs)

end FPP3
