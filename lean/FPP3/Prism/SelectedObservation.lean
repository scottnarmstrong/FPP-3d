module

public import FPP3.Prism.RegionalSelection
public import FPP3.Prism.RecordBridgeMark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrating a function of the selected record and observed state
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

theorem observed_integral (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    {G : WhiteNoiseConfig (Pt 2) → ℝ} (hg : Measurable G) (hi : Integrable G μ) :
    (∫ z, q z.1 * G (bridgeNoise U C A p z.1 z.2) ∂μ.prod (normalVector ι)) =
      ∫ w, bridgeLikelihood U C A p q w * G w ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let F := fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) =>
    q z.1 * G (bridgeNoise U C A p z.1 z.2)
  have hm := bridgeNoise_preserving hμ hU C A hp hp'
  have hf : Measurable F := (hq.1.comp measurable_fst).mul (hg.comp hm.measurable)
  have hj : Integrable F (μ.prod (normalVector ι)) := likelihood_mul_integrable
    (likelihood_preserving measurable_fst hq) ((hm.integrable_comp hi.aestronglyMeasurable).mpr hi)
  have hh := noiseObservation_preserving hμ hU (cut_unit C hp hp' A)
  have hk := (hh.integrable_comp hj.aestronglyMeasurable).mpr hj
  change (∫ z, F z ∂μ.prod (normalVector ι)) = _
  simp only [Function.comp_def] at hk
  rw [← preserving_integral_real hh hf,integral_prod _ hk]
  refine integral_congr_ae (ae_of_all _ fun w => ?_)
  change (∫ y, terminalLikelihood U C A p q w y * G
    (bridgeNoise U C A p (bridgeNoise U C A p w y) (cutInnovation U C p A (w,y))) ∂normalVector ι) = _
  simp_rw [bridgeNoise_reconstruct hU C A hp hp' (w,_)]
  rw [integral_mul_const]
  rfl

theorem selected_observed_integral (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d}) {G : β → WhiteNoiseConfig (Pt 2) → ℝ}
    (hg : ∀ d, Measurable[regionInfo S] (G d)) (hi : ∀ d, Integrable (G d) μ) :
    (∫ z, G (Y z.1) (bridgeNoise U C A p z.1 z.2) ∂μ.prod (normalVector ι)) =
      ∑ d, ∫ w, bridgeLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) w * G d w ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let F := fun d (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) => G d (bridgeNoise U C A p z.1 z.2)
  have hm := bridgeNoise_preserving hμ hU C A hp hp'
  have hf (d) : Integrable (F d) (μ.prod (normalVector ι)) :=
    (hm.integrable_comp (hi d).aestronglyMeasurable).mpr (hi d)
  have hr (d y) : Measurable[regionInfo S] (fun w => F d (w,y)) := by
    let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
    exact (hg d).comp (regional_noiseObservation hC measurable_id measurable_const)
  refine (selected_auxiliary_integral (regionInfo_le S) hy hf hr).trans ?_
  exact Finset.sum_congr rfl fun d _ => observed_integral hμ hU C A hp hp'
    (recordLikelihood_unit (regionInfo_le S) d) ((hg d).mono (regionInfo_le S) le_rfl) (hi d)

end FPP3
