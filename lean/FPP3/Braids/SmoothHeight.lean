module

public import FPP3.Braids.RecordStability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A smooth radial starting price and its supporting slope
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


noncomputable def smoothHeight (x : BraidSpace) : ℝ := √(1+‖x‖^2)

noncomputable def smoothSlope (x : BraidSpace) : BraidSpace := (smoothHeight x)⁻¹ • x

theorem smoothHeight_sq (x : BraidSpace) : smoothHeight x ^ 2 = 1+‖x‖^2 :=
  Real.sq_sqrt (by positivity)

theorem smoothHeight_nonneg (x : BraidSpace) : 0 ≤ smoothHeight x := Real.sqrt_nonneg _

theorem one_le_smoothHeight (x : BraidSpace) : 1 ≤ smoothHeight x :=
  le_of_sq_le_sq (by rw [smoothHeight_sq]; nlinarith) (smoothHeight_nonneg _)

theorem smoothHeight_pos (x : BraidSpace) : 0 < smoothHeight x :=
  zero_lt_one.trans_le (one_le_smoothHeight _)

theorem smoothHeight_zero : smoothHeight 0 = 1 := by simp [smoothHeight]

theorem norm_le_smoothHeight (x : BraidSpace) : ‖x‖ ≤ smoothHeight x :=
  le_of_sq_le_sq (by rw [smoothHeight_sq]; linarith) (smoothHeight_nonneg _)

theorem smoothHeight_upper (x : BraidSpace) : smoothHeight x ≤ 1+‖x‖ :=
  le_of_sq_le_sq (by rw [smoothHeight_sq]; linarith [norm_nonneg x]) (by positivity)

theorem smoothHeight_diff (x y : BraidSpace) : smoothHeight x - smoothHeight y ≤ ‖x-y‖ := by
  apply le_of_mul_le_mul_right _ (add_pos (smoothHeight_pos x) (smoothHeight_pos y))
  have he : ‖x‖ - ‖y‖ ≤ ‖x-y‖ := norm_sub_norm_le _ _
  calc
    _ = (‖x‖ - ‖y‖)*(‖x‖+‖y‖) := by
      linarith only [smoothHeight_sq x,smoothHeight_sq y]
    _ ≤ _ := mul_le_mul he (add_le_add (norm_le_smoothHeight x)
      (norm_le_smoothHeight y)) (by positivity) (norm_nonneg _)

theorem smoothHeight_lipschitz (x y : BraidSpace) :
    |smoothHeight x-smoothHeight y| ≤ ‖x-y‖ := by
  rw [abs_sub_le_iff]
  exact ⟨smoothHeight_diff _ _,(smoothHeight_diff _ _).trans_eq (norm_sub_rev _ _)⟩

theorem smoothSlope_norm (x : BraidSpace) : ‖smoothSlope x‖ ≤ 1 := by
  rw [smoothSlope,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr (smoothHeight_pos x)),
    inv_mul_le_iff₀ (smoothHeight_pos x),mul_one]
  exact norm_le_smoothHeight x

theorem smoothHeight_slope (x : BraidSpace) : smoothHeight x • smoothSlope x = x :=
  smul_inv_smul₀ (smoothHeight_pos x).ne' x

theorem smoothHeight_continuous : Continuous smoothHeight :=
  (continuous_const.add (continuous_id.norm.pow 2)).sqrt

theorem smoothSlope_continuous : Continuous smoothSlope :=
  (smoothHeight_continuous.inv₀ (fun x => (smoothHeight_pos x).ne')).smul continuous_id

end FPP3
