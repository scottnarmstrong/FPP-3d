module

public import FPP3.Track.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cost of a spatial rank in an exponential tail
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}

variable {X Y : RationalField} {p q x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem track_rank_exp (n : ℕ) :
    exp (16*(n:ℝ)) ≤ ((2:ℝ)^n)^32 := by
  apply (Real.le_log_iff_exp_le (by positivity)).mp
  rw [Real.log_pow,Real.log_pow]
  push_cast
  have he : 1/2 ≤ Real.log 2 := by linarith [Real.log_two_gt_d9]
  linarith only [mul_le_mul_of_nonneg_left he (Nat.cast_nonneg (α := ℝ) n)]

theorem track_rank_tail (hK : 0 < K) (hL : 0 ≤ L)
    (hC : 5000*exp 32*2^32 ≤ C) (hC' : 2*K ≤ C)
    (hn : (2:ℝ)^n ≤ 2*R) :
    5000*exp (-(L/(2*K)-32-16*n)) ≤ C*R^32*exp (-(L/C)) := by
  have hR : 0 < R := by linarith [show (0:ℝ) < 2^n by positivity]
  rw [show -(L/(2*K)-32-16*n) = 32 + 16*n + -(L/(2*K)) by ring,
    Real.exp_add,Real.exp_add,← mul_assoc,← mul_assoc]
  refine mul_le_mul ?_ (Real.exp_le_exp.mpr
    (neg_le_neg (div_le_div_of_nonneg_left hL (by positivity) hC'))) (by positivity)
    (by have : 0 < C := lt_of_lt_of_le (by positivity) hC'; positivity)
  have he := (track_rank_exp n).trans (pow_le_pow_left₀ (by positivity) hn 32)
  rw [mul_pow] at he
  refine (mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ 5000 * exp 32)).trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right hC (by positivity)

end FPP3
