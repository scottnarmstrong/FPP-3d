module

public import FPP3.Prism.IndicatorNorm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regional conditional means on a record atom
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter

namespace FPP3

variable {Ω ι β : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {D : Ω → β} {d : β} {E : Set Ω}
  {F : Ω → ι → ℝ} {M R : ℝ} {J : Finset ι}

noncomputable def rawRecordMark (P : Measure Ω) (m : MeasurableSpace Ω) (D : Ω → β) (d : β)
    (F : Ω → ι → ℝ) (x : Ω) (i : ι) : ℝ :=
  P[{x | D x = d}.indicator (fun y => F y i) | m] x / @recordLikelihood Ω β mΩ P m D d x

omit [IsProbabilityMeasure P] in
theorem regional_recordLikelihood : Measurable[m] (recordLikelihood P m D d) := by
  have he : Measurable[m] (eventMass P m {x | D x = d}) :=
    stronglyMeasurable_condExp.measurable
  exact measurable_const.min (measurable_const.max he)

omit [IsProbabilityMeasure P] in
theorem regional_rawRecordMark :
    Measurable[m] (rawRecordMark P m D d F) := by
  exact @Measurable.of_eval Ω ι (fun _ => ℝ) m _ _ fun i =>
    stronglyMeasurable_condExp.measurable.div (regional_recordLikelihood (P := P) (D := D) (d := d))

theorem rawRecordMark_sq (hm : m ≤ mΩ) (hd : MeasurableSet {x | D x = d}) (hf : Measurable F)
    (hR : 0 ≤ R) (hb : ∀ x, (∑ i ∈ J, F x i^2) ≤ R) :
    ∀ᵐ x ∂P, (∑ i ∈ J, rawRecordMark P m D d F x i^2) ≤ R := by
  filter_upwards [conditional_block_sq (P := P) (m := m) hd hf hR hb,
    recordLikelihood_ae (P := P) hm d hd] with x hx hx'
  simp only [rawRecordMark,div_pow,← Finset.sum_div,hx']
  by_cases he : eventMass P m {x | D x = d} x = 0
  · simpa only [he,zero_pow (show 2 ≠ 0 by decide),div_zero] using hR
  exact (div_le_iff₀ (sq_pos_of_ne_zero he)).mpr hx

theorem rawRecordMark_mass (hm : m ≤ mΩ) (hd : MeasurableSet {x | D x = d}) (hf : Measurable F)
    {i : ι} (hb : ∀ x, |F x i| ≤ M) :
    ∀ᵐ x ∂P, recordLikelihood P m D d x * rawRecordMark P m D d F x i =
      P[{x | D x = d}.indicator (fun y => F y i) | m] x := by
  have hi : Integrable (fun y => F y i) P :=
    Integrable.of_bound ((measurable_pi_apply i).comp hf).aestronglyMeasurable M
      (ae_of_all _ fun x => by rw [Real.norm_eq_abs]; exact hb _)
  have he := condExp_indicator_norm (m := m) hd hi
    (fun x => show ‖F x i‖ ≤ M by rw [Real.norm_eq_abs]; exact hb _)
  filter_upwards [he,recordLikelihood_ae (P := P) hm d hd] with x hx hx'
  rw [rawRecordMark,hx']
  by_cases hu : eventMass P m {x | D x = d} x = 0
  · rw [hu,mul_zero,norm_le_zero_iff] at hx
    rw [hu,zero_mul,hx]
  exact mul_div_cancel₀ _ hu

end FPP3
