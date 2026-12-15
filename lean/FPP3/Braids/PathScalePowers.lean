module

public import FPP3.Braids.PathScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fitting both the price loss and the boundary slope into the path scale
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
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}


theorem pathScale_sq (hH : 1 ≤ H) (hU : 1 ≤ U) :
    U ≤ (pathScale H U)^2 := by
  have hp := zero_le_one.trans hU
  refine le_trans ?_ (pow_le_pow_left₀ (by positivity)
    (pathScale_power (zero_le_one.trans hH) U) 2)
  rw [← Real.rpow_mul_natCast hp]
  exact (Real.rpow_one _).symm.le.trans (Real.rpow_le_rpow_of_exponent_le hU (by norm_num))

theorem pathScale_slack (hH : 1 ≤ H) (hU : 1 ≤ U) (hu : u ≤ U) (hM : 1 ≤ M) :
    u ≤ M * (pathScale H U)^2 :=
  (hu.trans (pathScale_sq hH hU)).trans (le_mul_of_one_le_left (sq_nonneg _) hM)

theorem pathScale_price_power (hH : 1 ≤ H) (hU : 1 ≤ U) :
    U * U^((58:ℝ)/100) * (pathScale H U)^((1:ℝ)/100) ≤ (pathScale H U)^2 := by
  have hp := zero_lt_one.trans_le hU
  have ht := zero_lt_one.trans_le (pathScale_one hH hp.le)
  have he : U * U^((58:ℝ)/100) ≤ (pathScale H U)^((199:ℝ)/100) := by
    refine le_trans ?_ (Real.rpow_le_rpow (by positivity)
      (pathScale_power (zero_le_one.trans hH) U) (by norm_num))
    rw [← Real.rpow_mul hp.le]
    have hb := Real.rpow_le_rpow_of_exponent_le hU (by norm_num :
      (1:ℝ)+58/100 ≤ 83/100 * (199/100))
    rwa [Real.rpow_add hp,Real.rpow_one] at hb
  refine (mul_le_mul_of_nonneg_right he (by positivity :
    0 ≤ (pathScale H U)^((1:ℝ)/100))).trans_eq ?_
  rw [← Real.rpow_add ht,show (199:ℝ)/100+1/100=2 by norm_num,Real.rpow_two]

theorem pathScale_price (hH : 1 ≤ H) (hU : 1 ≤ U) (hM : 1 ≤ M) :
    U * (3*U)^((58:ℝ)/100) * (3*M*pathScale H U)^((1:ℝ)/100)
      ≤ 9 * M * (pathScale H U)^2 := by
  have hp := zero_le_one.trans hU
  have hq := zero_le_one.trans hM
  have ht := zero_le_one.trans (pathScale_one hH hp)
  have h₁ : (3:ℝ)^((58:ℝ)/100) ≤ 3 :=
    (Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 3)
      (by norm_num : (58:ℝ)/100 ≤ 1)).trans_eq (Real.rpow_one _)
  have h₂ : (3*M)^((1:ℝ)/100) ≤ 3*M :=
    (Real.rpow_le_rpow_of_exponent_le (by linarith only [hM] : 1 ≤ 3*M)
      (by norm_num : (1:ℝ)/100 ≤ 1)).trans_eq (Real.rpow_one _)
  rw [Real.mul_rpow (by norm_num) hp,Real.mul_rpow (by positivity) ht]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (pathScale_price_power hH hU)
    (by positivity : 0 ≤ 9*M))
  exact (mul_le_mul (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h₁
    (by positivity : 0 ≤ U^((58:ℝ)/100))) hp)
    (mul_le_mul_of_nonneg_right h₂ (by positivity : 0 ≤ (pathScale H U)^((1:ℝ)/100)))
    (by positivity) (by positivity)).trans_eq (by ring)

end FPP3
