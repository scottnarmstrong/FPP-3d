module

public import FPP3.Prism.BernsteinAlgebra
public import FPP3.Prism.ExponentialRemainder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A variance-sensitive Gaussian exponential estimate

The right side keeps the true variance of the observable. Only the
allowed scale of the tilt uses the worst-case Lipschitz bound.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

variable {F : (ι → ℝ) → ℝ} {L : ℝ}

theorem centered_normalVector_bernstein (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hc : ∫ x, F x ∂normalVector ι = 0) (hsmall : (π/2)^2 * L ≤ 1 / 12) :
    (∫ x, exp (F x) ∂normalVector ι) ≤ 1 + 2 * variance F (normalVector ι) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi := euclideanLipSq_memLp hL hf
  have hz : MemLp (fun x => exp (F x) - 1) 2 (normalVector ι) := by
    suffices he : MemLp (fun x => exp (F x)) 2 (normalVector ι) from he.sub (memLp_const 1)
    apply (memLp_two_iff_integrable_sq hm.exp.aestronglyMeasurable).mpr
    have hh := (normalVector_concentration hL hf (2:ℕ)).1
    simp only [hc,sub_zero,exp_nat_mul] at hh
    exact hh
  have he : variance F (normalVector ι) = ∫ x, F x ^ 2 ∂normalVector ι := by
    rw [variance_eq_integral hm.aemeasurable,hc]
    simp only [sub_zero]
  have hv := (normalVector_variance hL hf).trans hsmall
  rw [he] at hv ⊢
  refine centered_exp_bound hi hz hc (hv.trans (by norm_num)) ?_
  refine (exp_remainder_variance hL hf hz).trans ?_
  have hh := mul_le_mul_of_nonneg_right hsmall
    (integral_nonneg (μ := normalVector ι) (fun x => sq_nonneg (exp (F x) - 1)))
  linarith only [hh]

theorem normalVector_bernstein (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (t : ℝ) (hsmall : (π/2)^2 * (t^2 * L) ≤ 1 / 12) :
    (∫ x, exp (t * (F x - ∫ y, F y ∂normalVector ι)) ∂normalVector ι) ≤
      1 + 2 * (t^2 * variance F (normalVector ι)) := by
  let m := ∫ y, F y ∂normalVector ι
  let G := fun x => t * (F x - m)
  have hg : EuclideanLipSq (t^2 * L) G := by
    intro x y
    unfold G
    rw [← mul_sub,sub_sub_sub_cancel_right,mul_pow,mul_assoc]
    exact mul_le_mul_of_nonneg_left (hf x y) (sq_nonneg _)
  have hi := (euclideanLipSq_memLp hL hf).integrable (by norm_num)
  have hc : ∫ x, G x ∂normalVector ι = 0 := by
    unfold G
    rw [integral_const_mul,integral_sub hi (integrable_const m),integral_const,
      probReal_univ,one_smul,show (∫ x, F x ∂normalVector ι) = m from rfl,sub_self,mul_zero]
  have he := centered_normalVector_bernstein (by positivity) hg hc hsmall
  unfold G at he
  rw [variance_const_mul,variance_sub_const hi.aestronglyMeasurable] at he
  exact he

end FPP3
