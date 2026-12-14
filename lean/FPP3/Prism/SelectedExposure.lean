module

public import FPP3.Prism.ExposureTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selection by the actual crossing record

The test associated with each possible record may use the noisy
observation of the region and its innovations. The information
is computed from the conditional law of the record given this
same region.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {S : Set (Pt 2)} {β : Type*} [Fintype β] {D : WhiteNoiseConfig (Pt 2) → β}
  {L t : ℝ}
  {F : β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}

theorem selected_exposure_identity (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hd : ∀ i, MeasurableSet {w | D w = i}) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hobs : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hm : ∀ i, Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (F i)))
    (hi : ∀ i, Integrable (Function.uncurry (F i)) (μ.prod (normalVector ι))) :
    (∫ z, exposureTest U C A p (F (D z.1)) z ∂μ.prod (normalVector ι)) =
      ∑ i, ∫ w, innovationGap U C A p (recordLikelihood μ (regionInfo S) D i)
        w (F i w) ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have he (i : β) := integrable_exposureTest hμ hU C A hp hp' (hi i)
  have hh (i : β) (y : ι → ℝ) :
      Measurable[regionInfo S] (fun w => exposureTest U C A p (F i) (w,y)) :=
    regional_observation_test hobs (regional_centered_test (hm i)) y
  rw [selected_auxiliary_integral (regionInfo_le S) hd he hh]
  exact Finset.sum_congr rfl fun i _ =>
    exposureTest_pairing hμ hU C A hp hp' (recordLikelihood_unit (regionInfo_le S) i)
      (measurable_product_extension (regionInfo_le S) (hm i)) (hi i)

theorem selected_exposure_bound (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hd : ∀ i, MeasurableSet {w | D w = i}) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hobs : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hm : ∀ i, Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (F i)))
    (hi : ∀ i, Integrable (Function.uncurry (F i)) (μ.prod (normalVector ι))) :
    |∫ z, exposureTest U C A p (F (D z.1)) z ∂μ.prod (normalVector ι)| ≤
      ∑ i, ∫ w, |innovationGap U C A p (recordLikelihood μ (regionInfo S) D i)
        w (F i w)| ∂μ := by
  rw [selected_exposure_identity hμ hU hd hp hp' hobs hm hi]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  exact abs_integral_le_integral_abs

end FPP3
