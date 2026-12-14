module

public import FPP3.Prism.LikelihoodGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weighted averages and square bounds

Each calculation uses the original probability measure with
a nonnegative weight bounded by one. The average at zero mass
is zero by the real division convention.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {q F G : Ω → ℝ} {a b L : ℝ}

noncomputable def weightedMean (P : Measure Ω) (q F : Ω → ℝ) : ℝ :=
  (∫ x, q x * F x ∂P) / (∫ x, q x ∂P)

theorem weighted_integrable (hq : UnitLikelihood q) (hf : Measurable F)
    (hi : Integrable (fun x => q x * F x^2) P) :
    Integrable (fun x => q x * F x) P := by
  refine ((likelihood_integrable hq).add hi).mono'
    (hq.1.mul hf).aestronglyMeasurable (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (hq.2 x).1,Pi.add_apply,← mul_one_add]
  exact mul_le_mul_of_nonneg_left (abs_le.mpr
    ⟨by linarith only [sq_nonneg (F x+1),sq_nonneg (F x)],
     by linarith only [sq_nonneg (F x-1),sq_nonneg (F x)]⟩) (hq.2 x).1

theorem weightedMean_mul (P : Measure Ω) [IsProbabilityMeasure P] (hq : UnitLikelihood q)
    (F : Ω → ℝ) :
    (∫ x, q x ∂P) * weightedMean P q F = ∫ x, q x * F x ∂P := by
  rw [weightedMean]
  by_cases h : (∫ x, q x ∂P) = 0
  · have hh := (integral_eq_zero_iff_of_nonneg (fun x => (hq.2 x).1)
      (likelihood_integrable hq)).mp h
    rw [h,zero_mul,integral_eq_zero_of_ae ?_]
    filter_upwards [hh] with x hx
    simp [hx]
  exact mul_div_cancel₀ _ h

theorem weightedMean_bound (P : Measure Ω) [IsProbabilityMeasure P] (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ x, |F x| ≤ L) :
    |weightedMean P q F| ≤ L := by
  have hh := (likelihood_integral_bounds (P := P) hq).1
  rcases hh.eq_or_lt with h | h
  · simp only [weightedMean,← h,div_zero,abs_zero,hL]
  have hi := Integrable.of_bound (μ := P) hf.aestronglyMeasurable L
    (ae_of_all _ fun x => by simpa only [Real.norm_eq_abs] using hb x)
  rw [weightedMean,abs_div,abs_of_pos h,div_le_iff₀ h,mul_comm,← integral_mul_const]
  refine abs_integral_le_integral_abs.trans (integral_mono
    (likelihood_mul_integrable hq hi).abs ((likelihood_integrable hq).mul_const L) ?_)
  intro x
  simp only [abs_mul,abs_of_nonneg (hq.2 x).1]
  exact mul_le_mul_of_nonneg_left (hb x) (hq.2 x).1

theorem weighted_square_le (hq : UnitLikelihood q) (hf : Measurable F)
    (hi : Integrable (fun x => q x * F x^2) P)
    (h : (∫ x, q x * F x ∂P) = (∫ x, q x ∂P) * a) :
    (∫ x, q x ∂P) * a^2 ≤ ∫ x, q x * F x^2 ∂P := by
  have hj : Integrable (fun x => q x * F x * (2*a) - q x * a^2) P :=
    ((weighted_integrable hq hf hi).mul_const _).sub ((likelihood_integrable hq).mul_const _)
  have he := integral_mono hj hi fun x => by
    linarith only [mul_nonneg (hq.2 x).1 (sq_nonneg (F x-a))]
  rw [integral_sub ((weighted_integrable hq hf hi).mul_const _)
    ((likelihood_integrable hq).mul_const _),integral_mul_const,integral_mul_const,h] at he
  linarith only [he]

end FPP3
