module

public import FPP3.Prism.SteinProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mixed fourth moments of Gaussian linear forms
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}


noncomputable def linearFourthCost : ℝ := 1 + 5*(π/2)^2

theorem linearFourthCost_nonneg : 0 ≤ linearFourthCost := by
  unfold linearFourthCost
  positivity

theorem normalLinear_fourth (v : ι → ℝ) :
    (∫ x, normalLinear v x^4 ∂normalVector ι) ≤ linearFourthCost * (∑ i, v i^2)^2 := by
  have he : (∫ x, normalLinear v x ∂normalVector ι)^2 ≤ 0 := by
    change (∫ x, ∑ i, x i*v i ∂normalVector ι)^2 ≤ 0
    rw [normal_projection_zero]
    norm_num
  have hh := normalVector_fourth (linearNormSq_nonneg v) (normalLinear_lip v) he
  rw [normalLinear_square] at hh
  refine hh.trans ?_
  unfold linearFourthCost
  linarith only [sq_nonneg (∑ i, v i^2)]

theorem normalLinear_fourth_root (v : ι → ℝ) :
    √(∫ x, (normalLinear v x^2)^2 ∂normalVector ι) ≤ √linearFourthCost * (∑ i, v i^2) := by
  simp only [← pow_mul,show 2*2=4 by decide]
  refine (sqrt_le_sqrt (normalLinear_fourth v)).trans_eq ?_
  rw [sqrt_mul linearFourthCost_nonneg,sqrt_sq (linearNormSq_nonneg v)]

theorem normalLinear_mixed_fourth (v w : ι → ℝ) :
    (∫ x, normalLinear v x^2 * normalLinear w x^2 ∂normalVector ι) ≤ linearFourthCost * (∑ i, v i^2) * (∑ i, w i^2) := by
  have hh := integral_product_cauchy ((testMoments_linear v).pow 2).memLp
    ((testMoments_linear w).pow 2).memLp
  refine (le_abs_self _).trans (hh.trans ((mul_le_mul (normalLinear_fourth_root v)
    (normalLinear_fourth_root w) (sqrt_nonneg _) (mul_nonneg (sqrt_nonneg _)
      (linearNormSq_nonneg v))).trans_eq ?_))
  rw [mul_mul_mul_comm,← sq,sq_sqrt linearFourthCost_nonneg,mul_assoc]

theorem normalLinear_bound_sq (v w : ι → ℝ) :
    normalLinear v w^2 ≤ (∑ i, v i^2) * (∑ i, w i^2) := by
  rw [mul_comm]
  exact Finset.sum_mul_sq_le_sq_mul_sq _ _ _

end FPP3
