module

public import FPP3.Prism.GaussianSquareMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform Gaussian tails with an offset

The scale depends only on the common squared Lipschitz bound.
A bound on the mean enters only in the prefactor.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

variable {a L M : ℝ}

theorem square_laplace_offset {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : Ω → ℝ} {m : ℝ} (hm : Measurable F) (ha : 0 < a) (hM : |m| ≤ M)
    (hi : Integrable (fun x => exp (a * (F x - m)^2)) P) :
    Integrable (fun x => exp (a/2 * F x^2)) P ∧
    (∫ x, exp (a/2 * F x^2) ∂P) ≤ exp (a*M^2) * ∫ x, exp (a * (F x - m)^2) ∂P := by
  have hh : m^2 ≤ M^2 := by
    simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) hM 2
  have he (x : Ω) : exp (a/2 * F x^2) ≤ exp (a*M^2) * exp (a * (F x - m)^2) := by
    rw [← exp_add,exp_le_exp]
    linarith only [mul_le_mul_of_nonneg_left hh ha.le,
      mul_nonneg ha.le (sq_nonneg (F x - 2*m))]
  have hj : Integrable (fun x => exp (a/2 * F x^2)) P := by
    refine (hi.const_mul (exp (a*M^2))).mono' (by fun_prop) (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs,abs_of_pos (exp_pos _)]
    exact he x
  rw [← integral_const_mul]
  exact ⟨hj,integral_mono hj (hi.const_mul _) he⟩

theorem normalVector_uniform_square (hL : 0 ≤ L) (M : ℝ) :
    ∃ a K : ℝ, 0 < a ∧ 0 < K ∧
      ∀ {ι : Type*} [Fintype ι] {F : (ι → ℝ) → ℝ},
      EuclideanLipSq L F → |∫ x, F x ∂normalVector ι| ≤ M →
      Integrable (fun x => exp (a * F x^2)) (normalVector ι) ∧
      (∫ x, exp (a * F x^2) ∂normalVector ι) ≤ K := by
  obtain ⟨a,K,ha,hK,hsq⟩ := uniform_square_laplace
    (show 0 ≤ (π/2)^2 * L / 2 by positivity)
  refine ⟨a/2,exp (a*M^2)*K,by positivity,by positivity,?_⟩
  intro ι _ F hf hM
  let m := ∫ x, F x ∂normalVector ι
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have he (t : ℝ) : (∫ x, exp (t * (F x - m)) ∂normalVector ι) ≤
      exp ((π/2)^2 * L / 2 * t^2) := by
    refine (normalVector_concentration hL hf t).2.trans_eq ?_
    congr 1
    ring
  obtain ⟨hi,hh⟩ := hsq (hm.sub (measurable_const (a := m)))
    (fun t => (normalVector_concentration hL hf t).1) he
  obtain ⟨hj,hj'⟩ := square_laplace_offset hm ha hM hi
  exact ⟨hj,hj'.trans (mul_le_mul_of_nonneg_left hh (exp_pos _).le)⟩

end FPP3
