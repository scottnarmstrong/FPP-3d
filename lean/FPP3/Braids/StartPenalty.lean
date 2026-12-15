module

public import FPP3.Braids.SmoothTangent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The starting penalties used in the covariance comparison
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


noncomputable def startPenalty (ℓ : ℝ) (p x : BraidSpace) : ℝ :=
  ℓ*(smoothHeight (x-p) - 1)

noncomputable def penaltyGradient (ℓ : ℝ) (p x : BraidSpace) : BraidSpace :=
  ℓ • smoothSlope (x-p)

theorem startPenalty_nonneg (hℓ : 0 ≤ ℓ) (p x : BraidSpace) : 0 ≤ startPenalty ℓ p x :=
  mul_nonneg hℓ (sub_nonneg.mpr (one_le_smoothHeight _))

theorem startPenalty_center (ℓ : ℝ) (p : BraidSpace) : startPenalty ℓ p p = 0 := by
  simp [startPenalty,smoothHeight_zero]

theorem startPenalty_lower (hℓ : 1 ≤ ℓ) (p x : BraidSpace) :
    ‖x-p‖ ≤ 1 + startPenalty ℓ p x := by
  have he := mul_le_mul_of_nonneg_right hℓ (sub_nonneg.mpr (one_le_smoothHeight (x-p)))
  unfold startPenalty
  linarith only [he,norm_le_smoothHeight (x-p)]

theorem startPenalty_continuous (ℓ : ℝ) (p : BraidSpace) : Continuous (startPenalty ℓ p) :=
  continuous_const.mul ((smoothHeight_continuous.comp
    (continuous_id.sub continuous_const)).sub continuous_const)

theorem penaltyGradient_continuous (ℓ : ℝ) (p : BraidSpace) :
    Continuous (penaltyGradient ℓ p) :=
  (continuous_const (y := ℓ)).smul
    (smoothSlope_continuous.comp (continuous_id.sub (continuous_const (y := p))))

theorem startPenalty_lipschitz (hℓ : 0 ≤ ℓ) (p x y : BraidSpace) :
    |startPenalty ℓ p x - startPenalty ℓ p y| ≤ ℓ*dist x y := by
  rw [startPenalty,startPenalty,← mul_sub,sub_sub_sub_cancel_right,
    abs_mul,abs_of_nonneg hℓ,dist_eq_norm]
  exact mul_le_mul_of_nonneg_left ((smoothHeight_lipschitz (x-p) (y-p)).trans_eq
    (by rw [sub_sub_sub_cancel_right])) hℓ

theorem startPenalty_shift (hℓ : 0 ≤ ℓ) (x p q : BraidSpace) :
    |startPenalty ℓ p x - startPenalty ℓ q x| ≤ ℓ*dist p q := by
  rw [startPenalty,startPenalty,← mul_sub,sub_sub_sub_cancel_right,
    abs_mul,abs_of_nonneg hℓ,dist_eq_norm]
  exact mul_le_mul_of_nonneg_left ((smoothHeight_lipschitz (x-p) (x-q)).trans_eq
    (by rw [sub_sub_sub_cancel_left,norm_sub_rev])) hℓ

theorem penaltyGradient_norm (hℓ : 0 ≤ ℓ) (p x : BraidSpace) :
    ‖penaltyGradient ℓ p x‖ ≤ ℓ := by
  rw [penaltyGradient,norm_smul,Real.norm_eq_abs,abs_of_nonneg hℓ]
  exact mul_le_of_le_one_right hℓ (smoothSlope_norm _)

theorem startPenalty_tangent (hℓ : 0 ≤ ℓ) (p x y : BraidSpace) :
    startPenalty ℓ p x - startPenalty ℓ p y - ⟪x-y,penaltyGradient ℓ p y⟫ ∈
      Icc 0 (ℓ*‖x-y‖^2/2) := by
  have he := smooth_tangent (x-p) (y-p)
  rw [sub_sub_sub_cancel_right] at he
  rw [startPenalty,startPenalty,penaltyGradient,real_inner_smul_right]
  exact ⟨by linarith only [mul_le_mul_of_nonneg_left he.1 hℓ],
    by linarith only [mul_le_mul_of_nonneg_left he.2 hℓ]⟩

theorem penaltyGradient_inverse (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R)
    (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) :
    dist x y ≤ 2*(1+(B+R))^3*dist (penaltyGradient ℓ p x) (penaltyGradient ℓ p y) := by
  have hB := (norm_nonneg _).trans hx
  have hR := (norm_nonneg _).trans hp
  have hh (z : BraidSpace) (hz : ‖z‖ ≤ B) : smoothHeight (z-p) ≤ 1+(B+R) :=
    (smoothHeight_upper _).trans (add_le_add le_rfl ((norm_sub_le _ _).trans (add_le_add hz hp)))
  have he := smoothSlope_inverse (hh x hx) (hh y hy)
  rw [sub_sub_sub_cancel_right] at he
  rw [dist_eq_norm,dist_eq_norm,penaltyGradient,penaltyGradient,← smul_sub,
    norm_smul,Real.norm_eq_abs,abs_of_nonneg (zero_le_one.trans hℓ)]
  exact he.trans (mul_le_mul_of_nonneg_left
    (le_mul_of_one_le_left (norm_nonneg _) hℓ) (by positivity))

end FPP3
