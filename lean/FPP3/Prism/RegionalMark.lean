module

public import FPP3.Prism.RecordMark
public import Mathlib.MeasureTheory.Function.ConditionalExpectation.PullOut
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing the measured mark under its likelihood
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter

namespace FPP3

variable {Ω ι β : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {D : Ω → β} {d : β} {E : Set Ω}
  {F : Ω → ι → ℝ} {M R : ℝ} {J : Finset ι}
variable [Fintype ι]

theorem recordMark_ae (hm : m ≤ mΩ) (hd : MeasurableSet {x | D x = d}) (hf : Measurable F)
    (hb : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) :
    recordMark P m D d F =ᵐ[P] rawRecordMark P m D d F := by
  have he : ∀ᵐ x ∂P, ∀ J : Finset ι, (∑ i ∈ J, rawRecordMark P m D d F x i^2) ≤ markCap F J :=
    ae_all_iff.mpr fun J => rawRecordMark_sq hm hd hf (markCap_nonneg _ _) (fun x => le_markCap hb x J)
  filter_upwards [he] with x hx
  exact indicator_of_mem (show x ∈ markSet F (rawRecordMark P m D d F) from mem_iInter.mpr hx) _

theorem recordMark_mass (hm : m ≤ mΩ) (hd : MeasurableSet {x | D x = d}) (hf : Measurable F)
    (hb : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) (i : ι) :
    ∀ᵐ x ∂P, recordLikelihood P m D d x * recordMark P m D d F x i =
      P[{x | D x = d}.indicator (fun y => F y i) | m] x := by
  obtain ⟨L,hL⟩ := hb i
  filter_upwards [recordMark_ae (P := P) hm hd hf hb,
    rawRecordMark_mass (P := P) hm hd hf hL] with x hx hx'
  rw [hx,hx']

theorem recordMark_pairing (hm : m ≤ mΩ) (hd : MeasurableSet {x | D x = d}) (hf : Measurable F)
    (hb : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) (i : ι)
    {G : Ω → ℝ} (hg : Measurable[m] G) (hi : Integrable G P) :
    (∫ x, {x | D x = d}.indicator (fun y => F y i * G y) x ∂P) =
      ∫ x, recordLikelihood P m D d x * recordMark P m D d F x i * G x ∂P := by
  obtain ⟨L,hL⟩ := hb i
  have hh : Measurable (fun x => F x i) := (measurable_pi_apply i).comp hf
  have hj : Integrable (fun x => F x i) P :=
    Integrable.of_bound hh.aestronglyMeasurable L
      (ae_of_all _ fun x => by rw [Real.norm_eq_abs]; exact hL _)
  have he : Integrable (fun x => F x i * G x) P := by
    refine (hi.norm.const_mul L).mono' (hh.mul (hg.mono hm le_rfl)).aestronglyMeasurable
      (ae_of_all _ fun x => ?_)
    rw [norm_mul,Real.norm_eq_abs (F x i)]
    exact mul_le_mul_of_nonneg_right (hL x) (norm_nonneg _)
  have hh' : {x | D x = d}.indicator (fun y => F y i * G y) =
      {x | D x = d}.indicator (fun y => F y i) * G := by
    ext x
    by_cases h : D x = d <;> simp [h]
  have hi' := he.indicator hd
  rw [hh'] at hi' ⊢
  rw [← integral_condExp (μ := P) hm,integral_congr_ae
    (condExp_mul_of_stronglyMeasurable_right hg.stronglyMeasurable hi' (hj.indicator hd))]
  refine integral_congr_ae ?_
  filter_upwards [recordMark_mass (P := P) hm hd hf hb i] with x hx
  rw [Pi.mul_apply,hx]

end FPP3
