module

public import FPP3.Braids.ShellInflation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Scale inflation in terms of the shell's local radius
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}


theorem ordered_shell_ratio (h : j ≤ k) :
    (2:ℝ)^(k-j) = dyadicSize j / dyadicSize k := by
  rw [dyadicSize,dyadicSize,inv_div_inv,eq_div_iff (by positivity),← pow_add,Nat.sub_add_cancel h]

theorem shell_scale_spread (hu : u ∈ Ioc (dyadicSize (k+1)) (dyadicSize k)) (j : ℕ) :
    (2:ℝ)^(shellDistance j k) ≤ 2*max (dyadicSize j/u) (dyadicSize j/u)⁻¹ := by
  have hd := dyadicSize_pos j
  have hk := dyadicSize_pos k
  have hp := (dyadicSize_pos _).trans hu.1
  rcases le_total j k with h | h
  · rw [shellDistance,Nat.sub_eq_zero_of_le h,zero_add,ordered_shell_ratio h]
    refine (div_le_div_of_nonneg_left hd.le hp hu.2).trans ?_
    have he := le_max_left (dyadicSize j/u) (dyadicSize j/u)⁻¹
    linarith only [he,div_pos hd hp]
  rw [shellDistance,Nat.sub_eq_zero_of_le h,add_zero,ordered_shell_ratio h]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (le_max_right _ _) (by norm_num))
  have hq := hu.1
  rw [dyadicSize_half] at hq
  rw [inv_div,← mul_div_assoc]
  exact div_le_div_of_nonneg_right (by linarith only [hq]) hd.le

theorem shell_inflation_ratio (hu : u ∈ Ioc (dyadicSize (k+1)) (dyadicSize k)) (j : ℕ) :
    shellInflation (shellDistance j k) ≤
      2 * (max (dyadicSize j/u) (dyadicSize j/u)⁻¹)^((1:ℝ)/100) := by
  have hd := dyadicSize_pos j
  have hp := (dyadicSize_pos _).trans hu.1
  have hm : 0 ≤ max (dyadicSize j/u) (dyadicSize j/u)⁻¹ :=
    (div_pos hd hp).le.trans (le_max_left _ _)
  have he := Real.rpow_le_rpow (by positivity) (shell_scale_spread hu j)
    (by norm_num : (0:ℝ) ≤ 1/100)
  rw [Real.mul_rpow (by norm_num) hm] at he
  refine he.trans (mul_le_mul_of_nonneg_right ?_ (Real.rpow_nonneg hm _))
  exact (Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2)
    (by norm_num : (1:ℝ)/100 ≤ 1)).trans_eq (Real.rpow_one _)

end FPP3
