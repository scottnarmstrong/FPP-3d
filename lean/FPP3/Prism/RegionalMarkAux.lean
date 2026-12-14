module

public import FPP3.Prism.RegionalMark
public import FPP3.Prism.RegionalSelection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting vector marks in an enlarged experiment
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter

namespace FPP3

variable {Ω ι β : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {D : Ω → β} {d : β} {E : Set Ω}
  {F : Ω → ι → ℝ} {M R : ℝ} {J : Finset ι}
variable [Fintype ι]
variable {Γ : Type*} [MeasurableSpace Γ] {Q : Measure Γ} [IsProbabilityMeasure Q]

omit [IsProbabilityMeasure P] [IsProbabilityMeasure Q] in
theorem marked_product_integrable {H : Ω → ℝ} (hh : Measurable H) (hL : ∀ x, |H x| ≤ M)
    {G : Ω × Γ → ℝ} (hi : Integrable G (P.prod Q)) :
    Integrable (fun z => H z.1 * G z) (P.prod Q) := by
  refine (hi.norm.const_mul M).mono'
    ((hh.comp measurable_fst).aestronglyMeasurable.mul hi.aestronglyMeasurable)
    (ae_of_all _ fun z => ?_)
  rw [norm_mul,Real.norm_eq_abs (H z.1)]
  exact mul_le_mul_of_nonneg_right (hL z.1) (norm_nonneg _)

theorem recordMark_pairing_auxiliary (hm : m ≤ mΩ) (hd : MeasurableSet {x | D x = d}) (hf : Measurable F)
    (hb : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) (i : ι)
    {G : Ω × Γ → ℝ} (hg : ∀ y, Measurable[m] (fun x => G (x,y)))
    (hi : Integrable G (P.prod Q)) :
    (∫ z, {z : Ω × Γ | D z.1 = d}.indicator (fun z => F z.1 i * G z) z ∂P.prod Q) =
      ∫ z, recordLikelihood P m D d z.1 * recordMark P m D d F z.1 i * G z ∂P.prod Q := by
  obtain ⟨L,hL⟩ := hb i
  have hh : Measurable (fun x => F x i) := (measurable_pi_apply i).comp hf
  have he : MeasurableSet {z : Ω × Γ | D z.1 = d} := hd.preimage measurable_fst
  have hj := (marked_product_integrable hh hL hi).indicator he
  have hm' : Measurable (fun x => recordMark P m D d F x i) :=
    (measurable_pi_apply i).comp (regional_recordMark.mono hm le_rfl)
  have hq := recordLikelihood_unit (P := P) (D := D) hm d
  have hh' (x : Ω) : |recordLikelihood P m D d x * recordMark P m D d F x i| ≤ |L| := by
    rw [abs_mul,abs_of_nonneg (hq.2 x).1]
    exact (mul_le_of_le_one_left (abs_nonneg _) (hq.2 x).2).trans
      (recordMark_bound i (abs_nonneg L) (fun x => (hL x).trans (le_abs_self L)) x)
  have hk := marked_product_integrable (hq.1.mul hm') hh' hi
  simp only [Pi.mul_apply] at hk
  rw [integral_prod_symm _ hj,integral_prod_symm _ hk]
  refine integral_congr_ae ?_
  filter_upwards [hi.prod_left_ae] with y hy
  have ht (x : Ω) : {z : Ω × Γ | D z.1 = d}.indicator (fun z => F z.1 i * G z) (x,y) =
      {x | D x = d}.indicator (fun x => F x i * G (x,y)) x := by
    by_cases h : D x = d <;> simp [h]
  simp_rw [ht]
  exact recordMark_pairing hm hd hf hb i (hg y) hy

theorem selected_marked_integral [Fintype β] {G : β → Ω × Γ → ℝ}
    (hm : m ≤ mΩ) (hd : ∀ d, MeasurableSet {x | D x = d}) (hf : Measurable F)
    (hb : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) (i : ι)
    (hg : ∀ d y, Measurable[m] (fun x => G d (x,y)))
    (hi : ∀ d, Integrable (G d) (P.prod Q)) :
    (∫ z, F z.1 i * G (D z.1) z ∂P.prod Q) =
      ∑ d, ∫ z, recordLikelihood P m D d z.1 * recordMark P m D d F z.1 i * G d z ∂P.prod Q := by
  classical
  have he : (fun z : Ω × Γ => F z.1 i * G (D z.1) z) =
      fun z => ∑ d, {z : Ω × Γ | D z.1 = d}.indicator (fun z => F z.1 i * G d z) z := by
    funext z
    simp [indicator]
  obtain ⟨L,hL⟩ := hb i
  have hh : Measurable (fun x => F x i) := (measurable_pi_apply i).comp hf
  have hE (d : β) : MeasurableSet {z : Ω × Γ | D z.1 = d} := (hd d).preimage measurable_fst
  rw [he,integral_finsetSum _ (fun d _ =>
    (marked_product_integrable hh hL (hi d)).indicator (hE d))]
  exact Finset.sum_congr rfl fun d _ =>
    recordMark_pairing_auxiliary hm (hd d) hf hb i (hg d) (hi d)

end FPP3
