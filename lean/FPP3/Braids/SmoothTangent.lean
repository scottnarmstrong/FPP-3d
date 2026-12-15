module

public import FPP3.Braids.SmoothHeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two-sided tangent control and a polynomial inverse for the slope
-/

public section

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


theorem smooth_tangent_identity (x y : BraidSpace) :
    2*smoothHeight y*(smoothHeight x-smoothHeight y-⟪x-y,smoothSlope y⟫) =
      ‖x-y‖^2-(smoothHeight x-smoothHeight y)^2 := by
  have he : smoothHeight y * ⟪x-y,smoothSlope y⟫ = ⟪x,y⟫-‖y‖^2 := by
    rw [← real_inner_smul_right,smoothHeight_slope,inner_sub_left,real_inner_self_eq_norm_sq]
  rw [norm_sub_sq_real]
  linarith only [he,smoothHeight_sq x,smoothHeight_sq y]

theorem smooth_tangent (x y : BraidSpace) :
    smoothHeight x-smoothHeight y-⟪x-y,smoothSlope y⟫ ∈ Icc 0 (‖x-y‖^2/2) := by
  have he := smooth_tangent_identity x y
  have hp := smoothHeight_pos y
  constructor
  · apply le_of_mul_le_mul_left _ (show 0 < 2*smoothHeight y by positivity)
    have hh := pow_le_pow_left₀ (abs_nonneg _) (smoothHeight_lipschitz x y) 2
    rw [sq_abs] at hh
    linarith only [hh,he]
  apply le_of_mul_le_mul_left _ (show 0 < 2*smoothHeight y by positivity)
  have hh := mul_le_mul_of_nonneg_right (one_le_smoothHeight y) (sq_nonneg ‖x-y‖)
  linarith only [hh,he,sq_nonneg (smoothHeight x-smoothHeight y)]

theorem smoothSlope_margin (x : BraidSpace) :
    1 ≤ 2*(smoothHeight x)^2*(1-‖smoothSlope x‖) := by
  have hp : smoothHeight x*‖smoothSlope x‖ = ‖x‖ := by
    have hh := congrArg norm (smoothHeight_slope x)
    rwa [norm_smul,Real.norm_eq_abs,abs_of_pos (smoothHeight_pos x)] at hh
  have he := mul_nonneg (sub_nonneg.mpr (norm_le_smoothHeight x))
    (sub_nonneg.mpr (norm_le_smoothHeight x))
  linarith only [he,smoothHeight_sq x,congrArg (fun z => smoothHeight x*z) hp]

theorem smoothSlope_inverse (hx : smoothHeight x ≤ R) (hy : smoothHeight y ≤ R) :
    ‖x-y‖ ≤ 2*R^3*‖smoothSlope x-smoothSlope y‖ := by
  have hp := smoothHeight_pos x
  have hq := smoothHeight_pos y
  have he : x-y = smoothHeight x • (smoothSlope x-smoothSlope y) +
      (smoothHeight x-smoothHeight y) • smoothSlope y := by
    rw [smul_sub,sub_smul,smoothHeight_slope,smoothHeight_slope]
    abel
  have hh := norm_add_le (smoothHeight x • (smoothSlope x-smoothSlope y))
      ((smoothHeight x-smoothHeight y) • smoothSlope y)
  rw [← he,norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_pos hp] at hh
  have ht : ‖x-y‖*(1-‖smoothSlope y‖) ≤ smoothHeight x*‖smoothSlope x-smoothSlope y‖ := by
    linarith only [hh,mul_le_mul_of_nonneg_right (smoothHeight_lipschitz x y)
      (norm_nonneg (smoothSlope y))]
  calc
    _ ≤ 2*smoothHeight y^2*(‖x-y‖*(1-‖smoothSlope y‖)) := by
      linarith only [mul_le_mul_of_nonneg_right (smoothSlope_margin y) (norm_nonneg (x-y))]
    _ ≤ _ := by
      rw [show 2*R^3*‖smoothSlope x-smoothSlope y‖ =
          2*R^2*(R*‖smoothSlope x-smoothSlope y‖) by ring]
      exact mul_le_mul (by gcongr)
        (ht.trans (mul_le_mul_of_nonneg_right hx (norm_nonneg _)))
        (mul_nonneg (norm_nonneg _) (sub_nonneg.mpr (smoothSlope_norm _))) (by positivity)

end FPP3
