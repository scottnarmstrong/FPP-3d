module

public import FPP3.Prism.CosineDifference
public import FPP3.Prism.NestedLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lipschitz estimates for a nonlinear difference
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {A N : (ι → ℝ) → ℝ} {K E τ : ℝ} {J : ℕ → Set ι}


theorem cosineDifference_global (ht : 0 < τ) (x y n m : ℝ) :
    (cosineDifference τ x n - cosineDifference τ y m)^2 ≤
      8*τ^2*(n-m)^2 + 32*τ^2*(x-y)^2 := by
  have ha := cosineTest_lipschitz ht (x+n) (y+m)
  have he : |(x+n)-(y+m)| ≤ |x-y| + |n-m| := by
    rw [add_sub_add_comm]
    exact abs_add_le _ _
  have hb := ha.trans (mul_le_mul_of_nonneg_left he (by positivity))
  have hk := cosineTest_lipschitz ht x y
  have hh : |cosineDifference τ x n - cosineDifference τ y m| ≤ 2*τ*|n-m| + 4*τ*|x-y| := by
    rw [cosineDifference,cosineDifference,sub_sub_sub_comm]
    refine (abs_sub _ _).trans ?_
    linarith only [hb,hk]
  have hu := add_le_add (sq_le_sq.mpr (hh.trans (le_abs_self _)))
    (sq_nonneg (2*τ*|n-m| - 4*τ*|x-y|))
  simp only [add_pow_two,sub_pow_two,mul_pow,sq_abs] at hu
  linarith only [hu]

omit [Fintype ι] in
theorem cosineDifference_lip_at (ht : 0 < τ) {x y : ι → ℝ} (S : ℝ)
    (ha : (A x - A y)^2 ≤ K*S) (hn : (N x - N y)^2 ≤ L*S) :
    (cosineDifference τ (A x) (N x) - cosineDifference τ (A y) (N y))^2 ≤
      (8*τ^2*(4*K+L))*S := by
  refine (cosineDifference_global ht _ _ _ _).trans ?_
  exact (add_le_add (mul_le_mul_of_nonneg_left hn (by positivity))
    (mul_le_mul_of_nonneg_left ha (by positivity))).trans_eq (by ring)

theorem cosineDifference_lip (ht : 0 < τ) (ha : EuclideanLipSq K A)
    (hn : EuclideanLipSq L N) :
    EuclideanLipSq (8*τ^2*(4*K+L)) (fun x => cosineDifference τ (A x) (N x)) :=
  fun x y => cosineDifference_lip_at ht _ (ha x y) (hn x y)

theorem cosineDifference_nested (ht : 0 < τ) (ha : NestedLip K J A) (hn : NestedLip L J N) :
    NestedLip (8*τ^2*(4*K+L)) J (fun x => cosineDifference τ (A x) (N x)) := by
  refine ⟨cosineDifference_lip ht ha.1 hn.1,fun l x y h => ?_⟩
  exact (cosineDifference_lip_at ht _ (ha.2 l x y h) (hn.2 l x y h)).trans_eq (by ring)

end FPP3
