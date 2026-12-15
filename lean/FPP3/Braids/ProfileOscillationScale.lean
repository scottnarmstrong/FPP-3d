module

public import FPP3.Braids.DirectedProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The comparison distance for the large spatial ball of radius H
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
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


noncomputable def oscillationTime (B H : ℝ) :=
  2*B*H^((6:ℝ)/5)

noncomputable def oscillationRadius (B M H : ℝ) :=
  M * (1+6*B) * H

theorem oscillationTime_le (hB : 1 ≤ B) (hH : 1 ≤ H) :
    2*B*H ≤ oscillationTime B H := by
  have hp := zero_le_one.trans hB
  exact mul_le_mul_of_nonneg_left ((Real.rpow_one H).symm.le.trans
    (Real.rpow_le_rpow_of_exponent_le hH (by norm_num : (1:ℝ) ≤ 6/5))) (by positivity)

theorem oscillationTime_pos (hB : 1 ≤ B) (hH : 1 ≤ H) :
    0 < oscillationTime B H := by
  have hp := zero_lt_one.trans_le hB
  have hq := zero_lt_one.trans_le hH
  exact lt_of_lt_of_le (by positivity) (oscillationTime_le hB hH)

theorem oscillationRadius_ge (hB : 1 ≤ B) (hH : 1 ≤ H) (hM : 1 ≤ M) :
    M * pathScale H (max B (3*oscillationTime B H)) ≤ oscillationRadius B M H := by
  have hp := zero_lt_one.trans_le hB
  have hq := zero_lt_one.trans_le hH
  have hm := zero_le_one.trans hM
  have ht := le_mul_of_one_le_right hp.le hH
  have he : B ≤ 3*oscillationTime B H := by
    linarith only [ht,oscillationTime_le hB hH,hp]
  have hb : (1:ℝ) ≤ 6*B := by linarith only [hB]
  have hu : (3*oscillationTime B H)^((83:ℝ)/100) ≤ 6*B*H := by
    rw [oscillationTime,show 3*(2*B*H^((6:ℝ)/5))=6*B*H^((6:ℝ)/5) by ring,
      Real.mul_rpow (by positivity) (by positivity),← Real.rpow_mul hq.le]
    exact mul_le_mul ((Real.rpow_le_rpow_of_exponent_le hb
      (by norm_num : (83:ℝ)/100 ≤ 1)).trans_eq (Real.rpow_one _))
      ((Real.rpow_le_rpow_of_exponent_le hH (by norm_num :
        (6:ℝ)/5 * (83/100) ≤ 1)).trans_eq (Real.rpow_one _)) (by positivity) (by positivity)
  rw [max_eq_right he,pathScale,oscillationRadius,mul_assoc M]
  exact mul_le_mul_of_nonneg_left (by linarith only [hu]) hm

theorem oscillationRadius_one (hB : 1 ≤ B) (hH : 1 ≤ H) (hM : 1 ≤ M) :
    1 ≤ oscillationRadius B M H :=
  one_le_mul_of_one_le_of_one_le
    (one_le_mul_of_one_le_of_one_le hM (by linarith only [hB])) hH

end FPP3
