module

public import FPP3.Prism.ConditionalBernstein
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Entropy transfer with the unconditional second moment of a centered increment
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {q F : Ω × (ι → ℝ) → ℝ} {t : ℝ}

theorem likelihood_linear_test {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {q F : Ω → ℝ} {v : ℝ} (hq : UnitLikelihood q)
    (hi : Integrable F P) (he : Integrable (fun x => exp (t * F x)) P)
    (hh : (∫ x, exp (t * F x) ∂P) ≤ 1 + v) :
    t * (∫ x, q x * F x ∂P) ≤ atomInformation P q + v * ∫ x, q x ∂P := by
  let G := fun x => t * F x - v
  have hg : Integrable G P := (hi.const_mul _).sub (integrable_const _)
  have he' : (fun x => exp (G x)) = fun x => exp (t * F x) / exp v :=
    funext fun _ => exp_sub _ _
  have hx : Integrable (fun x => exp (G x)) P := by rw [he']; exact he.div_const _
  have hu : (∫ x, exp (G x) ∂P) ≤ 1 := by
    rw [he',integral_div]
    exact (div_le_one (exp_pos _)).mpr (hh.trans (by linarith only [add_one_le_exp v]))
  have ha := atom_exponential_test (likelihood_integrable hq) (ae_of_all _ hq.2) hg hx hu
  have hb (x : Ω) : q x * G x = t * (q x * F x) - v*q x := by unfold G; ring
  simp_rw [hb] at ha
  rw [integral_sub ((likelihood_mul_integrable hq hi).const_mul _)
    ((likelihood_integrable hq).const_mul _),integral_const_mul,integral_const_mul] at ha
  exact sub_le_iff_le_add.mp ha

theorem likelihood_abs_test {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {q F : Ω → ℝ} {v : ℝ} (hq : UnitLikelihood q)
    (hi : Integrable F P)
    (h : ∀ s : ℝ, s^2=t^2 → Integrable (fun x => exp (s * F x)) P ∧
      (∫ x, exp (s * F x) ∂P) ≤ 1 + v) :
    t * |∫ x, q x * F x ∂P| ≤ atomInformation P q + v * ∫ x, q x ∂P := by
  rcases le_total 0 (∫ x, q x * F x ∂P) with he|he
  · rw [abs_of_nonneg he]
    exact likelihood_linear_test hq hi (h t rfl).1 (h t rfl).2
  rw [abs_of_nonpos he,mul_neg,← neg_mul]
  have hh := h (-t) (neg_sq _)
  exact likelihood_linear_test hq hi hh.1 hh.2

theorem conditional_gibbs (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hm : Measurable F)
    (hf : ∀ x, EuclideanLipSq L (fun y => F (x,y)))
    (hc : ∀ x, (∫ y, F (x,y) ∂normalVector ι) = 0)
    (hs : (π/2)^2 * (t^2 * L) ≤ 1 / 12) :
    t * |∫ z, q z * F z ∂P.prod (normalVector ι)| ≤
      atomInformation (P.prod (normalVector ι)) q +
      (2*t^2*(∫ z, F z^2 ∂P.prod (normalVector ι))) * ∫ z, q z ∂P.prod (normalVector ι) := by
  have hi := slice_square_integrable (P := P) hL hm hf hc
  have hj := (memLp_two_iff_integrable_sq hm.aestronglyMeasurable).mpr hi
  refine likelihood_abs_test hq (hj.integrable (by norm_num)) fun s he => ?_
  refine ⟨slice_exp_integrable hL hm hf hc s,?_⟩
  rw [← he]
  exact conditional_bernstein hL hm hf hc (by rwa [he])

end FPP3
