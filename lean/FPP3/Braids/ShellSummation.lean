module

public import FPP3.Braids.TimeCeiling
public import FPP3.Braids.ShellUnitLoss
public import FPP3.Braids.DyadicBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A geometric estimate for the sum of all inner shells
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}


noncomputable def shellSeries := 2 / (1 - dyadicRatio ((6:ℝ)/100))

theorem shellSeries_pos : 0 < shellSeries :=
  div_pos (by norm_num) (sub_pos.mpr (dyadicRatio_lt (by norm_num)))

theorem shellPower_half (hA : 0 ≤ A) :
    shellPower (A/2) ≤ shellPower A * dyadicRatio ((6:ℝ)/100) := by
  have hh := Real.rpow_le_rpow_of_exponent_ge (by norm_num : (0:ℝ) < 1/2)
    (by norm_num : (1:ℝ)/2 ≤ 1) (by norm_num : (6:ℝ)/100 ≤ 57/100)
  rw [shellPower,shellPower,dyadicRatio,show A/2 = A*(1/2) by ring,
    Real.mul_rpow hA (by norm_num),Real.mul_rpow hA (by norm_num),add_mul]
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left hh (by positivity))

theorem shellPower_step (hr : 0 < r) (j : ℕ) :
    shellSeries * shellPower (shellRadius r (j+1)) + 2 * shellPower (shellRadius r j)
      ≤ shellSeries * shellPower (shellRadius r j) := by
  have hp := shellRadius_cast_pos hr j
  rw [shellRadius_half,Rat.cast_div,Rat.cast_ofNat]
  have hs : shellSeries * (1 - dyadicRatio ((6:ℝ)/100)) = 2 :=
    div_mul_cancel₀ _ (sub_pos.mpr (dyadicRatio_lt (by norm_num : (0:ℝ) < 6/100))).ne'
  linarith only [mul_le_mul_of_nonneg_left (shellPower_half hp.le) shellSeries_pos.le,
    congrArg (fun x => x * shellPower (shellRadius r j)) hs]

theorem shellSeries_bound (hA : 0 ≤ A) (hD : 1 ≤ D) (he : A ≤ 2*D) :
    shellPower A ≤ 4 * D^((57:ℝ)/100) := by
  have hp : (1:ℝ) ≤ 2*D := by linarith only [hD]
  have hd := zero_le_one.trans hD
  have h₁ := (Real.rpow_le_rpow hA he (by norm_num : (0:ℝ) ≤ 6/100)).trans
    (Real.rpow_le_rpow_of_exponent_le hp (by norm_num : (6:ℝ)/100 ≤ 57/100))
  have h₂ := Real.rpow_le_rpow hA he (by norm_num : (0:ℝ) ≤ 57/100)
  have h₃ : (2*D)^((57:ℝ)/100) ≤ 2 * D^((57:ℝ)/100) := by
    rw [Real.mul_rpow (by norm_num) hd]
    exact mul_le_mul_of_nonneg_right ((Real.rpow_le_rpow_of_exponent_le
      (by norm_num : (1:ℝ) ≤ 2) (by norm_num : (57:ℝ)/100 ≤ 1)).trans_eq (Real.rpow_one _))
        (by positivity)
  unfold shellPower
  linarith only [h₁,h₂,h₃]

end FPP3
