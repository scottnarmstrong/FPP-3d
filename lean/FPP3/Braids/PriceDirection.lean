module

public import FPP3.Braids.StartPenalty
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First variation of the initial price under spatial translations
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


noncomputable def initialPrice (ℓ : ℝ) (p : BraidSpace) (w : RationalTrajectory) : ℝ :=
  startPenalty ℓ p (w 0)

noncomputable def initialGradient (ℓ : ℝ) (p : BraidSpace) (w : RationalTrajectory) :
    BraidSpace := penaltyGradient ℓ p (w 0)

theorem initialPrice_continuous (ℓ : ℝ) (p : BraidSpace) : Continuous (initialPrice ℓ p) :=
  (startPenalty_continuous ℓ p).comp (continuous_apply _)

theorem initialPrice_local (ℓ : ℝ) (p : BraidSpace) :
    LocalPrice 0 1 (initialPrice ℓ p) := by
  intro w w' he
  rw [initialPrice,initialPrice,he (left_mem_Icc.mpr zero_le_one)]

theorem initialGradient_continuous (ℓ : ℝ) (p : BraidSpace) :
    Continuous (initialGradient ℓ p) :=
  (penaltyGradient_continuous ℓ p).comp (continuous_apply _)

theorem initialGradient_local (ℓ : ℝ) (p e₀ : BraidSpace) :
    LocalPrice 0 1 (fun w => ⟪initialGradient ℓ p w,e₀⟫) := by
  intro w w' he
  simp only [initialGradient,he (left_mem_Icc.mpr zero_le_one)]

theorem constant_track_affine (a b : ℚ) (e₀ : BraidSpace) :
    (Icc a b).EqOn (fun _ => e₀) (affineTrack e₀ 0) := by
  intro l _
  simp [affineTrack]

theorem constant_track_regular (e₀ : BraidSpace) (a b : ℚ) :
    RegularTrack a b (fun _ => e₀) := by
  refine ⟨‖e₀‖,0,?_,fun _ _ => mem_univ _,?_⟩
  · intro l _
    rw [mem_closedBall,dist_zero_right]
  intro l _ m _ _
  simp

theorem initialPrice_tangent (hℓ : 0 ≤ ℓ) (he : ‖e₀‖ = 1) (p : BraidSpace) :
    ShiftTangent 0 0 1 0 0 (fun _ => e₀) (initialPrice ℓ p)
      (fun w => ⟪initialGradient ℓ p w,e₀⟫) ℓ := by
  intro w θ φ
  have hh := (startPenalty_tangent hℓ p (w 0+φ • e₀) (w 0+θ • e₀)).2
  rw [add_sub_add_left_eq_sub,← sub_smul,real_inner_smul_left,norm_smul,
    Real.norm_eq_abs,he,mul_one,sq_abs,real_inner_comm _ e₀] at hh
  simp only [tiltedPrice,initialPrice,initialGradient,cutVariation,actionCutSlope,cutEnergy,
    Pi.add_apply,Pi.smul_apply,inner_zero_right,norm_zero,zero_pow (by decide : 2 ≠ 0),
    mul_zero,zero_div,add_zero]
  linarith only [hh]

end FPP3
