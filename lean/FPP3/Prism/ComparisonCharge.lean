module

public import FPP3.Prism.CosineComparisonEnergy
public import FPP3.Prism.NestedInnovation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The charge paid by one record atom for changing its slope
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
variable {τ K : ℝ} {J : ℕ → Set ι}
    {g : WhiteNoiseConfig (Pt 2) → ι → ℝ}
    {h : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ι → ℝ}


theorem comparison_charge [IsProbabilityMeasure μ] (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hq : UnitLikelihood q) (hV : Measurable (Function.uncurry h)) (hu : Measurable g)
    (huK : ∀ w, (∑ i, g w i^2) ≤ K) (hvK : ∀ w y, (∑ i, h w y i^2) ≤ K)
    (hu' : ∀ w l i, i ∉ J l → g w i = 0)
    (hv' : ∀ w y l i, i ∉ J l → h w y i = 0) :
    (∫ w, q w * testEnergy J (centeredComparison τ t (g w) (h w)) ∂μ) ≤
      17*((16*(π/2)^2*(τ^2+K))*t*(∫ w, q w * markDifference (g w) (h w) ∂μ)) := by
  have hi := likelihood_mul_integrable hq (integrable_markDifference_family μ hu hV huK hvK)
  rw [← integral_const_mul,← integral_const_mul]
  refine integral_mono_of_nonneg (ae_of_all _ fun w =>
    mul_nonneg (hq.2 w).1 (weightedExposure_nonneg (testProfile_nonneg _ _)))
    ((hi.const_mul _).const_mul _) (ae_of_all _ fun w => ?_)
  have hm : Measurable (h w) := hV.comp measurable_prodMk_left
  exact (mul_le_mul_of_nonneg_left (centeredComparison_energy hτ ht ht' hm
    (huK w) (hvK w) (hu' w) (hv' w)) (hq.2 w).1).trans_eq (by ring)

theorem comparison_gap [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ) (hq : UnitLikelihood q) (e n : ℝ) (j k : ℕ)
    (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1) (hk : 0 ≤ K)
    (hV : Measurable (Function.uncurry h)) (hu : Measurable g)
    (huK : ∀ w, (∑ i, g w i^2) ≤ K) (hvK : ∀ w y, (∑ i, h w y i^2) ≤ K)
    (hu' : ∀ w l i, i ∉ windowSchedule C e n j k 0 l → g w i = 0)
    (hv' : ∀ w y l i, i ∉ windowSchedule C e n j k 0 l → h w y i = 0)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*(t*(16*τ^2*K)))) ≤ 1 / 12) :
    (∫ w, |innovationGap U C A (exposureVariance k) q w
      (centeredComparison τ t (g w) (h w))| ∂μ) ≤
      (∫ w, weightedExposure (windowInformation U C A 1 q e n j k 0 w) ∂μ) / θ +
      34*θ*((16*(π/2)^2*(τ^2+K))*t)*(∫ w, bridgeLikelihood U C A (exposureVariance k) q w *
        markDifference (g w) (h w) ∂μ) := by
  have hm (w) : Measurable (h w) := hV.comp measurable_prodMk_left
  have hh := integrated_nested_gap (μ := μ) hU C A zero_lt_one le_rfl hq e n j k
    (measurable_centeredComparison hu hV τ t) (by positivity)
    (fun w => centeredComparison_nested hτ ht ht' (hm w) (huK w) (hvK w) (hu' w) (hv' w))
    (fun w => centeredComparison_bound (hm w) τ t (g w)) hθ hs
  rw [one_mul] at hh
  refine hh.trans (add_le_add_right ?_ _)
  have he := comparison_charge (μ := μ) hτ ht ht'
    (bridgeLikelihood_unit U C A (exposureVariance k) hq) hV hu huK hvK
    (J := windowSchedule C e n j k 0) hu' hv'
  exact (mul_le_mul_of_nonneg_left he (by positivity)).trans_eq (by ring)

end FPP3
