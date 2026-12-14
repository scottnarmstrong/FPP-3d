module

public import FPP3.Prism.ConditionalGibbs
public import FPP3.Prism.MarkEnergy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Small exponential tests for bounded observations
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {q F : Ω → ℝ} {M t : ℝ}

theorem small_test_moment (hf : Measurable F) (hb : ∀ x, |F x| ≤ M) (hs : |t| * M ≤ 1) :
    Integrable (fun x => exp (t * F x)) P ∧
    (∫ x, exp (t * F x) ∂P) ≤ 1 + (t*(∫ x, F x ∂P) + t^2*(∫ x, F x^2 ∂P)) := by
  have hh (x) : |t*F x| ≤ 1 := by
    rw [abs_mul]
    exact (mul_le_mul_of_nonneg_left (hb x) (abs_nonneg _)).trans hs
  have hi : Integrable F P := Integrable.of_bound hf.aestronglyMeasurable M
    (ae_of_all _ fun x => by rw [Real.norm_eq_abs]; exact hb x)
  have hj := bounded_square_integrable (P := P) hf hb
  have he : Integrable (fun x => exp (t * F x)) P := by
    refine Integrable.of_bound (measurable_const.mul hf).exp.aestronglyMeasurable (exp 1)
      (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs,abs_of_nonneg (exp_pos _).le]
    exact exp_le_exp.mpr ((le_abs_self _).trans (hh x))
  have hk : Integrable (fun x => t*F x + t^2*F x^2) P :=
    (hi.const_mul _).add (hj.const_mul _)
  have hu : Integrable (fun x => 1 + (t*F x + t^2*F x^2)) P :=
    (integrable_const _).add hk
  refine ⟨he,(integral_mono he hu (fun x => ?_)).trans_eq ?_⟩
  · linarith only [(abs_le.mp (abs_exp_sub_one_sub_id_le (hh x))).2]
  rw [integral_add (integrable_const _) hk,integral_add (hi.const_mul _) (hj.const_mul _),
    integral_const_mul,integral_const_mul,integral_const,probReal_univ,one_smul]

theorem bounded_gibbs (hq : UnitLikelihood q) (hf : Measurable F) (hb : ∀ x, |F x| ≤ M) (hs : |t| * M ≤ 1) :
    t * likelihoodGap P q F ≤ atomInformation P q + t^2*(∫ x, F x^2 ∂P)*(∫ x, q x ∂P) := by
  have hi : Integrable F P := Integrable.of_bound hf.aestronglyMeasurable M
    (ae_of_all _ fun x => by rw [Real.norm_eq_abs]; exact hb x)
  obtain ⟨he,hh⟩ := small_test_moment (P := P) hf hb hs
  unfold likelihoodGap
  linarith only [likelihood_linear_test hq hi he hh]

theorem bounded_gibbs_abs (hq : UnitLikelihood q) (hf : Measurable F) (hb : ∀ x, |F x| ≤ M) (hs : |t| * M ≤ 1) :
    t * |likelihoodGap P q F| ≤ atomInformation P q + t^2*(∫ x, F x^2 ∂P)*(∫ x, q x ∂P) := by
  rcases le_total 0 (likelihoodGap P q F) with h|h
  · rw [abs_of_nonneg h]
    exact bounded_gibbs hq hf hb hs
  rw [abs_of_nonpos h,mul_neg,← neg_mul,← neg_sq t]
  exact bounded_gibbs hq hf hb (by rwa [abs_neg])

theorem reverse_gibbs (hq : UnitLikelihood q) (hf : Measurable F)
    (hb : ∀ x, 0 ≤ F x ∧ F x ≤ M) (hM : 0 < M) :
    (∫ x, q x ∂P) * (∫ x, F x ∂P) ≤
      2 * (∫ x, q x * F x ∂P) + 4*M*atomInformation P q := by
  have hF (x) : |F x| ≤ M := by rw [abs_of_nonneg (hb x).1]; exact (hb x).2
  have hs : |-(1/(2*M))| * M ≤ 1 := by
    rw [abs_neg,abs_of_pos (by positivity)]
    field_simp
    linarith only [hM]
  have hh := bounded_gibbs (P := P) hq hf hF hs
  have hi : Integrable F P := Integrable.of_bound hf.aestronglyMeasurable M
    (ae_of_all _ fun x => by rw [Real.norm_eq_abs]; exact hF x)
  have hj : (∫ x, F x^2 ∂P) ≤ M * (∫ x, F x ∂P) := by
    rw [← integral_const_mul]
    refine integral_mono (bounded_square_integrable hf hF) (hi.const_mul _) fun x => ?_
    rw [sq]
    exact mul_le_mul_of_nonneg_right (hb x).2 (hb x).1
  unfold likelihoodGap at hh
  field_simp at hh
  apply (mul_le_mul_iff_right₀ hM).mp
  linarith only [hh,mul_le_mul_of_nonneg_right hj (likelihood_integral_bounds (P := P) hq).1]

end FPP3
