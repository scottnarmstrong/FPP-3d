module

public import FPP3.Prism.NestedInnovation
public import FPP3.Prism.SelectedExposure
public import FPP3.Prism.ReferenceRow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nonlinear tests selected by the actual record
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
variable {F : β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}


theorem selected_nested_gap (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hC : ObservedIn U (cutLeft C (exposureVariance k) A) (cutRight C (exposureVariance k) A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hF : ∀ d, Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (F d)))
    (hL : 0 ≤ L) (hf : ∀ d w, NestedLip L (windowSchedule C t n j k 0) (F d w))
    (hb : ∀ d w x, |F d w x| ≤ M)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*L)) ≤ 1 / 12) :
    |∫ z, exposureTest U C A (exposureVariance k) (F (Y z.1)) z ∂μ.prod (normalVector ι)| ≤
      (∑ d, ∫ w, weightedExposure (windowInformation U C A 1
        (recordLikelihood μ (regionInfo S) Y d) t n j k 0 w) ∂μ) / θ +
      2*θ*(∫ z, testEnergy (windowSchedule C t n j k 0)
        (selectedProfile U C A (exposureVariance k) Y F z) ∂μ.prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hp := exposureVariance_bounds k
  have hm (d) := measurable_product_extension (regionInfo_le S) (hF d)
  have hi (d) : Integrable (Function.uncurry (F d)) (μ.prod (normalVector ι)) :=
    bounded_integrable_real (hm d) (fun z => hb d z.1 z.2)
  have hE := selected_observed_integral
    (G := fun d w => testEnergy (windowSchedule C t n j k 0) (F d w))
    hμ hU hp.1.le hp.2 hC hy
    (fun d => @measurable_testEnergy ι _ _ _ _ _ (regionInfo S) _ (hF d) hL (hf d) (hb d))
    (fun d => integrable_testEnergy (hm d) hL (hf d) (hb d))
  refine (selected_exposure_bound hμ hU hy hp.1.le hp.2 hC hF hi).trans ?_
  unfold selectedProfile
  rw [hE,Finset.sum_div,Finset.mul_sum,← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun d _ => ?_
  have hh := integrated_nested_gap (μ := μ) (q := recordLikelihood μ (regionInfo S) Y d) hU C A zero_lt_one le_rfl
    (recordLikelihood_unit (regionInfo_le S) d) t n j k (hm d) hL (hf d) (hb d) hθ hs
  rw [one_mul] at hh
  exact hh

end FPP3
