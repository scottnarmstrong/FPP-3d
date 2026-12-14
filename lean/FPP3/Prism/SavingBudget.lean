module

public import FPP3.Prism.SavingProbability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Summing the probability bound over a family of planes

Only the exceptional fraction is summed using information about
typical records. All other errors are bounded uniformly in the plane.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Real Finset

namespace FPP3

noncomputable def savingProbability : ℝ := gaussianUnitTail ^ 2 / 4

theorem savingProbability_pos : 0 < savingProbability :=
  div_pos (pow_pos gaussianUnitTail_pos 2) (by norm_num)

noncomputable def savingBudget (a b e t B : ℝ) : ℝ :=
  a + b + e / (t / 8) + 64 / B ^ 40

theorem savingBudget_mono {a b e a' b' e' t B : ℝ}
    (ha : a ≤ a') (hb : b ≤ b') (he : e ≤ e') (ht : 0 < t) :
    savingBudget a b e t B ≤ savingBudget a' b' e' t B :=
  add_le_add (add_le_add (add_le_add ha hb) (div_le_div_of_nonneg_right he (by positivity))) le_rfl

theorem sum_saving_probability {ι : Type*} {S : Finset ι}
    {V F : ι → ℝ} {a b d e t B : ℝ}
    (hd : d ≤ 1 / 2)
    (hbudget : savingBudget a b e t B ≤ savingProbability)
    (hF : ∑ i ∈ S, F i ≤ S.card / B ^ 40)
    (h : ∀ i ∈ S, (1-d) * gaussianUnitTail ^ 2 ≤
      V i + a + b + 64 * F i + e / (t / 8)) :
    S.card * savingProbability ≤ ∑ i ∈ S, V i := by
  have hh := sum_le_sum h
  simp only [sum_const, nsmul_eq_mul, sum_add_distrib, ← mul_sum] at hh
  have hj := mul_le_mul_of_nonneg_right hbudget (Nat.cast_nonneg (α := ℝ) S.card)
  have hk := mul_le_mul_of_nonneg_right hd
    (mul_nonneg (Nat.cast_nonneg (α := ℝ) S.card) (sq_nonneg gaussianUnitTail))
  unfold savingBudget savingProbability at hj
  unfold savingProbability
  rw [div_eq_mul_inv (S.card : ℝ)] at hF
  rw [div_eq_mul_inv (64 : ℝ)] at hj
  linarith only [hh,hj,hk,hF]

end FPP3
