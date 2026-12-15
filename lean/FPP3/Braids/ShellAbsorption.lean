module

public import FPP3.Braids.ShellCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Absorbing the small power of a geodesic's maximal radius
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


noncomputable def shellAmplitude (L : ℝ) := L * shellSeries * 4

theorem shellAmplitude_nonneg (hL : 0 ≤ L) : 0 ≤ shellAmplitude L := by
  have hh := shellSeries_pos
  unfold shellAmplitude
  positivity

theorem shell_radius_power (hD : 1 ≤ D) (hd : D ≤ H) (hM : H ≤ M) :
    D^((57:ℝ)/100) * M^((1:ℝ)/100) ≤ H * √(M/H) := by
  have hh := hD.trans hd
  have hp := zero_lt_one.trans_le hh
  have hr := (one_le_div hp).mpr hM
  have ht := zero_le_one.trans hr
  have he : M^((1:ℝ)/100) = H^((1:ℝ)/100)*(M/H)^((1:ℝ)/100) := by
    rw [← Real.mul_rpow hp.le ht,mul_div_cancel₀ _ hp.ne']
  rw [he,← mul_assoc,Real.sqrt_eq_rpow]
  refine mul_le_mul ?_ (Real.rpow_le_rpow_of_exponent_le hr (by norm_num))
    (by positivity) hp.le
  refine (mul_le_mul_of_nonneg_right (Real.rpow_le_rpow (zero_le_one.trans hD)
    hd (by norm_num : (0:ℝ) ≤ 57/100)) (by positivity : 0 ≤ H^((1:ℝ)/100))).trans ?_
  rw [← Real.rpow_add hp]
  exact (Real.rpow_le_rpow_of_exponent_le hh (by norm_num : (57:ℝ)/100+1/100 ≤ 1)).trans_eq
    (Real.rpow_one _)

theorem shellBudget_coarse (hL : 0 ≤ L) (hD : 1 ≤ D) (hd : D ≤ H) (hM : H ≤ M)
    (hu : 0 ≤ u) :
    shellBudget L D u M ≤ shellAmplitude L * (H * √(M/H)) := by
  have hp := zero_le_one.trans hD
  have hm := (hp.trans hd).trans hM
  have hl := shellAmplitude_nonneg hL
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (shell_radius_power hD hd hM) hl)
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (by positivity)
    (shellTime_le_one hu)) (by positivity)

noncomputable def shellExcursion (L : ℝ) := 10 + (3*shellAmplitude L)^2

theorem shellExcursion_one (L : ℝ) : 1 ≤ shellExcursion L := by
  unfold shellExcursion
  linarith only [sq_nonneg (3*shellAmplitude L)]

theorem shell_absorb (hH : 0 < H) (hM : H ≤ M)
    (he : 2*V ≤ 10*H + 3*(shellAmplitude L*(H*√(M/H)))) :
    2*V ≤ shellExcursion L * H + M := by
  have hp := (one_le_div hH).mpr hM
  have hs := mul_nonneg hH.le (sq_nonneg (3*shellAmplitude L - √(M/H)))
  have ht := congrArg (fun x => H*x) (Real.sq_sqrt (zero_le_one.trans hp))
  rw [mul_div_cancel₀ _ hH.ne'] at ht
  unfold shellExcursion
  nlinarith only [he,hs,ht,mul_nonneg (sq_nonneg (3*shellAmplitude L)) hH.le,
    hH.le.trans hM]

end FPP3
