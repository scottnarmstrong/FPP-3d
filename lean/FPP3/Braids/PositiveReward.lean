module

public import FPP3.Braids.LimitPressure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian summation under a deterministic lower bound on the correction
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem jump_kinetic (i : RationalStep) (h : (x,y) ∈ jumpCells √(stepSize i) k) :
    zNorm k ^ 2 / 4 - 2 ≤ kinetic (stepSize i) x y := by
  have ht := stepSize_pos i
  have hh := jumpCells_square (Real.sqrt_nonneg _) h
  rw [Real.sq_sqrt ht.le] at hh
  rw [kinetic,le_div_iff₀ (by positivity)]
  linarith only [hh]

theorem positive_jump_reward (hR : 1 ≤ R) (k : BraidLabel)
    (h : ∀ z, c ≤ rationalCorrection i X z) :
    jumpReward i √(stepSize i) R k X ≤ exp (2 - c * R) * exp (-(1/4) * zNorm k ^ 2) := by
  refine jumpReward_le _ (Real.sqrt_nonneg _) _ _ _ ?_
  intro x y hxy
  have hh : c ≤ X i (x,y) - kinetic (stepSize i) x y := h (x,y)
  have hk : 0 ≤ kinetic (stepSize i) x y := by
    have := stepSize_pos i
    unfold kinetic
    positivity
  have h₀ : 0 ≤ R := zero_le_one.trans hR
  rw [← Real.exp_add,Real.exp_le_exp]
  linarith only [mul_le_mul_of_nonneg_left hh h₀,mul_le_mul_of_nonneg_right hR hk,
    jump_kinetic i hxy]

end FPP3
