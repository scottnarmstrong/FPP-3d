module

public import FPP3.Prism.TailWeight
public import FPP3.Prism.RedrawKernel
import Mathlib.Tactic.Linarith

/-!
# Mean square of the exceptional fraction

Two independent bounds suffice. The fraction is never larger than one,
and above a prescribed denominator threshold it is bounded by the floor
plus four times the fresh lower-tail probability, divided by that threshold.
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {F G : Ω → ℝ} {Q δ e v : ℝ}

theorem tailFraction_sq_le (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1) {τ : ℝ} (hτ : 0 < τ) (h : τ ≤ freshMean P Q δ F) :
    tailFraction P Q δ F ^ 2 ≤ (δ + 4 * P.real {ω | F ω < -Q / 4}) / τ := by
  obtain ⟨hl,hu⟩ := tailFraction_bounds P hF Q hδ hδ'
  exact ((sq _).le.trans (mul_le_of_le_one_left hl hu)).trans ((div_le_div_of_nonneg_right
    (tailMean_le P hF Q hδ.le hδ') (hτ.trans_le h).le).trans
      (div_le_div_of_nonneg_left (by positivity) hτ h))

variable {Ξ : Type*} [MeasurableSpace Ξ] {R : Measure Ξ} [IsProbabilityMeasure R]
  {V : Ω × Ξ → ℝ}

theorem measurable_freshMean (R : Measure Ξ) [IsProbabilityMeasure R]
    (hV : Measurable V) (Q δ : ℝ) :
    Measurable (fun ω => freshMean R Q δ (fun x => V (ω,x))) :=
  ((continuous_predictionWeight Q δ).measurable.comp hV).stronglyMeasurable.integral_prod_right'.measurable

theorem measurable_tailFraction (R : Measure Ξ) [IsProbabilityMeasure R]
    (hV : Measurable V) (Q δ : ℝ) :
    Measurable (fun ω => tailFraction R Q δ (fun x => V (ω,x))) :=
  (((measurable_tailWeight Q δ).comp hV).stronglyMeasurable.integral_prod_right'.measurable).div
    (measurable_freshMean R hV Q δ)

theorem tailFraction_sq_integrable (hV : Measurable V) (Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1) :
    Integrable (fun ω => tailFraction R Q δ (fun x => V (ω,x)) ^ 2) P := by
  refine Integrable.of_bound ((measurable_tailFraction R hV Q δ).pow_const 2).aestronglyMeasurable
    1 (Filter.Eventually.of_forall fun ω => ?_)
  rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
  obtain ⟨hl,hu⟩ := tailFraction_bounds R (hV.comp (measurable_prodMk_left (x := ω))) Q hδ hδ'
  exact ((sq _).le.trans (mul_le_of_le_one_left hl hu)).trans hu

theorem tailFraction_sq_integral (P : Measure Ω) (R : Measure Ξ)
    [IsProbabilityMeasure P] [IsProbabilityMeasure R]
    (hV : Measurable V) (Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1) {τ : ℝ} (hτ : 0 < τ) :
    (∫ ω, tailFraction R Q δ (fun x => V (ω,x)) ^ 2 ∂P) ≤
      P.real {ω | freshMean R Q δ (fun x => V (ω,x)) < τ} +
      (δ + 4 * ∫ ω, fiberMass R {z | V z < -Q / 4} ω ∂P) / τ := by
  let A := {ω | freshMean R Q δ (fun x => V (ω,x)) < τ}
  let S := {z | V z < -Q / 4}
  have hA : MeasurableSet A := measurableSet_lt (measurable_freshMean R hV Q δ) measurable_const
  have hS : MeasurableSet S := measurableSet_lt hV measurable_const
  have hi : Integrable (fiberMass R S) P := fiberMass_integrable hS
  have hj : Integrable (fun ω => δ + 4 * fiberMass R S ω) P :=
    (integrable_const _).add (hi.const_mul 4)
  have he : P.real A + (δ + 4 * ∫ ω, fiberMass R S ω ∂P) / τ =
      ∫ ω, A.indicator (fun _ => (1 : ℝ)) ω + (δ + 4 * fiberMass R S ω) / τ ∂P := by
    rw [integral_add ((integrable_const _).indicator hA) (hj.div_const _), integral_indicator hA,
      setIntegral_const, smul_eq_mul, mul_one, integral_div, integral_add (integrable_const _)
        (hi.const_mul 4), integral_const_mul, integral_const, probReal_univ, one_smul]
  refine le_trans ?_ he.ge
  refine integral_mono (tailFraction_sq_integrable hV Q hδ hδ')
    (((integrable_const _).indicator hA).add (hj.div_const _)) (fun ω => ?_)
  have hf : Measurable (fun x => V (ω,x)) := hV.comp measurable_prodMk_left
  by_cases hw : ω ∈ A
  · rw [indicator_of_mem hw]
    obtain ⟨hl,hu⟩ := tailFraction_bounds R hf Q hδ hδ'
    have hh : 0 ≤ fiberMass R S ω := measureReal_nonneg
    exact (((sq _).le.trans (mul_le_of_le_one_left hl hu)).trans hu).trans (le_add_of_nonneg_right (by positivity))
  rw [indicator_of_notMem hw, zero_add]
  exact tailFraction_sq_le R hf Q hδ hδ' hτ (le_of_not_gt hw)

end FPP3
