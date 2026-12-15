module

public import FPP3.Braids.LocalWidthRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Keeping strictly positive powers after all changes of units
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


noncomputable def shellLoss (A : ℝ) :=
  (max A A⁻¹)^((1:ℝ)/100) * (max 1 A⁻¹)^((1:ℝ)/100) * (max 1 A⁻¹)^((1:ℝ)/10)

theorem shellLoss_nonneg (hA : 0 < A) : 0 ≤ shellLoss A := by
  unfold shellLoss
  positivity

theorem shell_small_power (hA : 0 < A) (he : A ≤ 1) :
    A^((1:ℝ)/5) * shellLoss A ≤ A^((6:ℝ)/100) := by
  have hh := (one_le_inv₀ hA).mpr he
  rw [shellLoss,max_eq_right hh,max_eq_right (he.trans hh)]
  rw [← Real.rpow_add (by positivity),← Real.rpow_add (by positivity),Real.inv_rpow hA.le,
    ← Real.rpow_neg hA.le,← Real.rpow_add hA]
  exact Real.rpow_le_rpow_of_exponent_ge hA he (by norm_num)

theorem shell_large_power (he : 1 ≤ A) :
    A^((11:ℝ)/20) * shellLoss A ≤ A^((57:ℝ)/100) := by
  have hh := (inv_le_one₀ (zero_lt_one.trans_le he)).mpr he
  rw [shellLoss,max_eq_left hh,max_eq_left (hh.trans he),Real.one_rpow,Real.one_rpow,
    mul_one,mul_one,← Real.rpow_add (zero_lt_one.trans_le he)]
  exact Real.rpow_le_rpow_of_exponent_le he (by norm_num)

noncomputable def shellPower (A : ℝ) := A^((6:ℝ)/100) + A^((57:ℝ)/100)

theorem shellPower_nonneg (hA : 0 ≤ A) : 0 ≤ shellPower A := by
  unfold shellPower
  positivity

theorem shell_price_loss (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hu : 0 < u) (hu' : u ≤ 1) (hd : 0 < d) (hd' : d ≤ 1) :
    localGauge ν d / localGauge ν u * shellLoss (d/u) ≤ K * shellPower (d/u) := by
  have hp := div_pos hd hu
  have hh := shellLoss_nonneg hp
  rcases le_total d u with he | he
  · refine (mul_le_mul_of_nonneg_right (localGauge_small hν hd he hu') hh).trans ?_
    exact (shell_small_power hp ((div_le_one hu).mpr he)).trans
      ((le_add_of_nonneg_right (by positivity : 0 ≤ (d/u)^((57:ℝ)/100))).trans
        (le_mul_of_one_le_left (shellPower_nonneg hp.le) hK))
  refine (mul_le_mul_of_nonneg_right (localGauge_large hν hg hu he hd') hh).trans ?_
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left ((shell_large_power ((one_le_div hu).mpr he)).trans
    (le_add_of_nonneg_left (by positivity))) (zero_le_one.trans hK)

end FPP3
