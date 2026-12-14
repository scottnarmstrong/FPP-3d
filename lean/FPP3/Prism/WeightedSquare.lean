module

public import FPP3.Prism.WeightedMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polarization with an unnormalized likelihood
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {q F G : Ω → ℝ} {a b L : ℝ}

theorem weighted_product_integrable (hq : UnitLikelihood q) (hf : Measurable F) (hg : Measurable G)
    (hi : Integrable (fun w => q w * F w^2) P) (hj : Integrable (fun w => q w * G w^2) P) :
    Integrable (fun w => q w * (F w * G w)) P := by
  refine (hi.add hj).mono' (hq.1.mul (hf.mul hg)).aestronglyMeasurable (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (hq.2 w).1,Pi.add_apply,← mul_add]
  apply mul_le_mul_of_nonneg_left _ (hq.2 w).1
  refine abs_le.mpr ⟨?_,?_⟩
  · linarith only [sq_nonneg (F w+G w),sq_nonneg (F w),sq_nonneg (G w)]
  linarith only [sq_nonneg (F w-G w),sq_nonneg (F w),sq_nonneg (G w)]

theorem weighted_pair_square (hq : UnitLikelihood q) (hf : Measurable F) (hg : Measurable G)
    (hi : Integrable (fun w => q w * F w^2) P) (hj : Integrable (fun w => q w * G w^2) P) (a b : ℝ) :
    Integrable (fun w => q w * (a*F w+b*G w)^2) P ∧
    (∫ w, q w * (a*F w+b*G w)^2 ∂P) =
      a^2 * (∫ w, q w * F w^2 ∂P) + b^2 * (∫ w, q w * G w^2 ∂P) +
      (2*a*b) * ∫ w, q w * (F w*G w) ∂P := by
  have hh (w) : q w * (a*F w+b*G w)^2 =
      a^2*(q w*F w^2) + b^2*(q w*G w^2) + (2*a*b)*(q w*(F w*G w)) := by ring
  have hk := weighted_product_integrable hq hf hg hi hj
  have hl : Integrable (fun w => a^2*(q w*F w^2) + b^2*(q w*G w^2)) P :=
    (hi.const_mul _).add (hj.const_mul _)
  simp_rw [hh]
  refine ⟨hl.add (hk.const_mul _),?_⟩
  rw [integral_add hl (hk.const_mul _),integral_add (hi.const_mul _) (hj.const_mul _),
    integral_const_mul,integral_const_mul,integral_const_mul]

theorem weighted_pair_mean (hf : Integrable (fun w => q w * F w) P)
    (hg : Integrable (fun w => q w * G w) P) (a b : ℝ) {x y m : ℝ}
    (h : (∫ w, q w * F w ∂P) = m*x) (h' : (∫ w, q w * G w ∂P) = m*y) :
    (∫ w, q w * (a*F w+b*G w) ∂P) = m * (a*x + b*y) := by
  have he (w) : q w * (a*F w+b*G w) = a*(q w*F w)+b*(q w*G w) := by ring
  simp_rw [he]
  rw [integral_add (hf.const_mul _) (hg.const_mul _),integral_const_mul,integral_const_mul,h,h']
  ring

end FPP3
