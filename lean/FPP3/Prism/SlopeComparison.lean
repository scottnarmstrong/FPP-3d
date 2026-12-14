module

public import FPP3.Prism.SlopeActionPairing
public import FPP3.Prism.ReferenceRow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The measured slope comparison with a charge for the actual displacement
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}
variable {β : Type*} {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β} {d : β}
  {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M R : ℝ} {J : Finset ι}
variable {Γ : Type*} [mΓ : MeasurableSpace Γ] {P : Measure Γ} [IsProbabilityMeasure P]
variable {B : Finset ι} {O : Set ι} {E K θ ε α : ℝ}
    {H : β → (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ}

theorem slope_comparison [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (hα : 0 < α) (hα' : α ≤ 1)
    (hC : ObservedIn U (cutLeft C (α*exposureVariance k) A) (cutRight C (α*exposureVariance k) A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hh : ∀ d, Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (H d)))
    (hH : ∀ d z, DisplacementProfile E K m O (windowSchedule C t n j k m) (H d z))
    (hB : ∀ i ∈ B, i ∉ O) (hW : ∀ x, (∑ i ∈ B, F x i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε)
    (hf : Measurable F) (hF : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) :
    ε/2 * recordSlopeError μ P S Y U C A (α*exposureVariance k) B F H ≤
      (∫ z, recordSlopeAction μ S Y U C A (α*exposureVariance k) B F H ε K z ∂(μ.prod ((normalVector ι).prod P))) + (∑ d, ∫ w, weightedExposure (windowInformation U C A α (recordLikelihood μ (regionInfo S) Y d) t n j k m w) ∂μ) / θ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hp := mul_nonneg hα.le (exposureVariance_bounds k).1.le
  have hp' := (mul_le_of_le_one_left (exposureVariance_bounds k).1.le hα').trans (exposureVariance_bounds k).2
  have hq (d) := recordLikelihood_unit (P := μ) (D := Y) (regionInfo_le S) d
  have hw (d : β) : Measurable (fun z : (WhiteNoiseConfig (Pt 2) × Γ) =>
      recordBridgeMark μ S Y d U C A (α*exposureVariance k) F z.1) :=
    ((regional_recordBridgeMark hC).mono (regionInfo_le S) le_rfl).comp measurable_fst
  have ht (d : β) : Measurable (Function.uncurry (H d)) :=
    measurable_product_extension (sup_le_sup (MeasurableSpace.comap_mono (regionInfo_le S)) le_rfl)
      (hh d)
  have he (d : β) : ε/2 * (∫ z, bridgeLikelihood U C A (α*exposureVariance k) (recordLikelihood μ (regionInfo S) Y d) z.1 * slopeError B (H d z) (recordBridgeMark μ S Y d U C A (α*exposureVariance k) F z.1) ∂(μ.prod P)) + (∑ i, ∫ z, bridgeLikelihood U C A (α*exposureVariance k) (recordLikelihood μ (regionInfo S) Y d) z.1 * recordBridgeMark μ S Y d U C A (α*exposureVariance k) F z.1 i * recordSlopeProbe μ S Y U C A (α*exposureVariance k) B F H ε d z i ∂(μ.prod P)) ≤
      (∫ z, terminalLikelihood U C A (α*exposureVariance k) (recordLikelihood μ (regionInfo S) Y d) z.1.1 z.2 * recordSlopeTest μ S Y U C A (α*exposureVariance k) B F H ε K d z ∂((μ.prod P).prod (normalVector ι))) + (∫ w, weightedExposure (windowInformation U C A α (recordLikelihood μ (regionInfo S) Y d) t n j k m w) ∂μ) / θ := by
    refine window_slope_integral (P := P) hU C A hα hα' (hq d) t n j k m
      (ht d) (hw d) (hH d) hB (fun z => ?_) hc
    exact recordBridgeMark_block (by have hu := (hH d z).1; positivity) hW z.1
  rw [recordSlopeAction_pairing hμ hU hp hp' hC hy hh hH hB hW hc hf hF,recordSlopeError,Finset.mul_sum,
    Finset.sum_div,← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun d _ => ?_
  exact le_trans ((le_sub_iff_add_le).mpr (he d)) (le_of_eq (by ring))

end FPP3
