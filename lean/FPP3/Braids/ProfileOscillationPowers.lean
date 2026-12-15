module

public import FPP3.Braids.ProfileOscillationScale
public import FPP3.Braids.LocalEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The correction and kinetic contributions grow sublinearly in H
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
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


theorem oscillationError (hL : 0 ≤ L) (hB : 1 ≤ B) (hH : 1 ≤ H) (hM : 1 ≤ M) :
    localErrorBound L (B+3*oscillationTime B H) (oscillationRadius B M H) ≤
      L*(7*B)*(M*(1+6*B))*H^((4:ℝ)/5) := by
  have hp := zero_lt_one.trans_le hB
  have hq := zero_lt_one.trans_le hH
  have hm := zero_le_one.trans hM
  have ht := oscillationTime_pos hB hH
  have hr : 1 ≤ M*(1+6*B) :=
    one_le_mul_of_one_le_of_one_le hM (by linarith only [hB])
  have hb : (1:ℝ) ≤ 7*B := by linarith only [hB]
  have h₀ : B+3*oscillationTime B H ≤ 7*B*H^((6:ℝ)/5) := by
    have hh := le_mul_of_one_le_right hp.le
      (Real.one_le_rpow hH (by norm_num : (0:ℝ) ≤ 6/5))
    unfold oscillationTime
    linarith only [hh]
  have h₁ := Real.rpow_le_rpow (by positivity) h₀ (by norm_num : (0:ℝ) ≤ 58/100)
  rw [Real.mul_rpow (by positivity) (by positivity),← Real.rpow_mul hq.le] at h₁
  have h₂ := (Real.rpow_le_rpow_of_exponent_le hb
    (by norm_num : (58:ℝ)/100 ≤ 1)).trans_eq (Real.rpow_one _)
  have h₃ := (Real.rpow_le_rpow_of_exponent_le hr
    (by norm_num : (1:ℝ)/100 ≤ 1)).trans_eq (Real.rpow_one _)
  rw [localErrorBound,oscillationRadius,Real.mul_rpow (zero_le_one.trans hr) hq.le]
  have h₄ := mul_le_mul (mul_le_mul_of_nonneg_left
    (h₁.trans (mul_le_mul_of_nonneg_right h₂ (by positivity))) hL)
    (mul_le_mul_of_nonneg_right h₃ (by positivity : 0 ≤ H^((1:ℝ)/100)))
    (by positivity) (by positivity)
  have h₅ := Real.rpow_le_rpow_of_exponent_le hH
    (by norm_num : (6:ℝ)/5*(58/100)+1/100 ≤ 4/5)
  rw [Real.rpow_add hq] at h₅
  exact h₄.trans (le_trans (le_of_eq (by ring)) (mul_le_mul_of_nonneg_left h₅ (by positivity)))

theorem oscillationKinetic (hB : 1 ≤ B) (hH : 1 ≤ H) (M : ℝ) :
    2 * oscillationRadius B M H ^ 2 / oscillationTime B H ≤
      (M*(1+6*B))^2 * H^((4:ℝ)/5) := by
  have hp := zero_lt_one.trans_le hH
  rw [div_le_iff₀ (oscillationTime_pos hB hH),oscillationRadius,oscillationTime]
  have he : H^((4:ℝ)/5)*H^((6:ℝ)/5) = H^2 := by
    rw [← Real.rpow_add hp,show (4:ℝ)/5+6/5=2 by norm_num,Real.rpow_two]
  have ht := le_mul_of_one_le_right
    (show 0 ≤ 2*(M*(1+6*B))^2*H^2 by positivity) hB
  conv_rhs => rw [show (M*(1+6*B))^2 * H^((4:ℝ)/5) * (2*B*H^((6:ℝ)/5)) =
    2*(M*(1+6*B))^2*(H^((4:ℝ)/5)*H^((6:ℝ)/5))*B by ring,he]
  exact (le_of_eq (by ring)).trans ht

end FPP3
