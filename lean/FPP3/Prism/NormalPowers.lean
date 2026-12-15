module

public import FPP3.Prism.SquareVariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite moments and a relative fourth moment estimate
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

theorem euclideanLipSq_exp (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (s : ℝ) :
    Integrable (fun x => exp (s*F x)) (normalVector ι) := by
  let m := ∫ x, F x ∂normalVector ι
  have hh := (normalVector_concentration hL hf s).1.mul_const (exp (s*m))
  have he (x) : exp (s*F x) = exp (s*(F x-m))*exp (s*m) := by
    rw [← exp_add]
    ring_nf
  simp_rw [he]
  exact hh

theorem euclideanLipSq_pow (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (j : ℕ) :
    Integrable (fun x => F x ^ j) (normalVector ι) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi := ((euclideanLipSq_exp hL hf 1).add
    (euclideanLipSq_exp hL hf (-1))).mul_const (j.factorial:ℝ)
  refine hi.mono' (hm.pow_const _).aestronglyMeasurable (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_pow,← div_le_iff₀ (by positivity : 0 < (j.factorial:ℝ))]
  refine (pow_div_factorial_le_exp _ (abs_nonneg (F x)) j).trans ?_
  simp only [one_mul,neg_mul]
  rcases le_total 0 (F x) with h|h
  · rw [abs_of_nonneg h]
    exact le_add_of_nonneg_right (exp_pos _).le
  rw [abs_of_nonpos h]
  exact le_add_of_nonneg_left (exp_pos _).le

theorem euclideanLipSq_pow_memLp (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (j : ℕ) :
    MemLp (fun x => F x ^ j) 2 (normalVector ι) := by
  apply (memLp_two_iff_integrable_sq (euclideanLipSq_pow hL hf j).aestronglyMeasurable).mpr
  simpa only [pow_mul] using euclideanLipSq_pow hL hf (j*2)

theorem normalVector_second (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hh : (∫ x, F x ∂normalVector ι)^2 ≤ M) :
    (∫ x, F x^2 ∂normalVector ι) ≤ (π/2)^2*L + M := by
  have hv := normalVector_variance hL hf
  rw [variance_eq_sub (euclideanLipSq_memLp hL hf)] at hv
  simp only [Pi.pow_apply] at hv
  linarith only [hv,hh]

theorem normalVector_fourth (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hh : (∫ x, F x ∂normalVector ι)^2 ≤ M) :
    (∫ x, F x^4 ∂normalVector ι) ≤ (5*(π/2)^2*L + M) * (∫ x, F x^2 ∂normalVector ι) := by
  have hv := normalVector_square_variance hL hf
  rw [variance_eq_sub (euclideanLipSq_pow_memLp hL hf 2)] at hv
  have hx := mul_le_mul_of_nonneg_right (normalVector_second hL hf hh)
    (integral_nonneg (μ := normalVector ι) (fun x => sq_nonneg (F x)))
  simp only [Pi.pow_apply,← pow_mul,show 2*2=4 by decide] at hv
  linarith only [hv,hx]

end FPP3
