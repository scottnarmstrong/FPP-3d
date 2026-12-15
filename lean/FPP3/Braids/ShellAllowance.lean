module

public import FPP3.Braids.ShellHolder
public import FPP3.Braids.ShellUnitLoss
public import FPP3.Braids.ShellScaleRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform price allowance for one rescaled shell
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


noncomputable def shellFactor (C Z K : ℝ) :=
  2*shellCoefficient C*Z*K^((1:ℝ)/100)*K

theorem shellFactor_nonneg (hC : 0 ≤ C) (hZ : 0 ≤ Z) (hK : 0 ≤ K) :
    0 ≤ shellFactor C Z K := by
  have hc := shellCoefficient_nonneg hC
  unfold shellFactor
  positivity

theorem shell_allowance (hC : 0 ≤ C) (hZ : 0 ≤ Z) (hK : 1 ≤ K) (hR : 1 ≤ R)
    (hA : 0 < A) (hu : 0 ≤ u) (hu' : u ≤ A) (hV : 0 ≤ V)
    (hl : L ≤ 2*(max A A⁻¹)^((1:ℝ)/100)) (hv : V * shellLoss A ≤ K * shellPower A) :
    V * (shellCoefficient C * (Z*L) * (K * max 1 A⁻¹ * R)^((1:ℝ)/100) * (u/A)^((1:ℝ)/10))
      ≤ shellFactor C Z K * shellPower A * (min 1 u)^((1:ℝ)/10) * R^((1:ℝ)/100) := by
  have hp := zero_le_one.trans hK
  have hr := zero_le_one.trans hR
  have hc := shellCoefficient_nonneg hC
  have hh := Real.rpow_le_rpow (by positivity) (shell_duration_ratio hA hu hu') (by norm_num :
    (0:ℝ) ≤ 1/10)
  have he := mul_le_mul_of_nonneg_left (mul_le_mul (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hl hZ) hc)
    (show 0 ≤ (K * max 1 A⁻¹ * R)^((1:ℝ)/100) by positivity)) hh (by positivity)
    (by positivity)) hV
  refine he.trans ?_
  have hd : 0 ≤ min 1 u := le_min zero_le_one hu
  rw [Real.mul_rpow (by positivity) hd,Real.mul_rpow (by positivity) hr,
    Real.mul_rpow hp (by positivity)]
  let F := 2 * shellCoefficient C * Z * K^((1:ℝ)/100) *
    (min 1 u)^((1:ℝ)/10) * R^((1:ℝ)/100)
  have hf : 0 ≤ F := by unfold F; positivity
  refine le_trans (b:=F * (V * shellLoss A)) (le_of_eq ?_)
    ((mul_le_mul_of_nonneg_left hv hf).trans_eq ?_)
  · unfold F shellLoss
    ring
  unfold F shellFactor
  ring

end FPP3
