module

public import FPP3.Braids.AffineReverse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common quadratic correction on two adjacent slabs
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish


def CutAction (V : RationalField × RationalField) (a u b : ℚ)
    (w : RationalTrajectory) (D : ℝ) : Prop :=
  ∃ D₁ D₂ : ℝ, ActionLe V.1 w (Icc a u) a u D₁ ∧
    ActionLe V.2 w (Icc u b) u b D₂ ∧ D₁ + D₂ ≤ D

theorem cutPair_action (hX : RationalComposes X) (ha : a ≤ u) (hb : u ≤ b) :
    CutAction (cutPair a u b X) a u b w D ↔ ActionLe X w (Icc a b) a b D := by
  simp only [CutAction,cutPair,exact_restriction]
  exact (actionLe_split_iff hX ha hb).symm

noncomputable def actionCutSlope (a u b : ℚ) (q₁ q₂ : BraidSpace) (w : RationalTrajectory) : ℝ :=
  ⟪w u - w a,q₁⟫ + ⟪w b - w u,q₂⟫

noncomputable def cutEnergy (a u b : ℚ) (q₁ q₂ : BraidSpace) : ℝ :=
  ((u:ℝ)-a)*‖q₁‖^2/2 + ((b:ℝ)-u)*‖q₂‖^2/2

noncomputable def cutVariation (a u b : ℚ) (q₁ q₂ : BraidSpace)
    (w : RationalTrajectory) (θ : ℝ) : ℝ :=
  θ*actionCutSlope a u b q₁ q₂ w + θ^2*cutEnergy a u b q₁ q₂

noncomputable def velocityShift (a u b : ℚ) (p₁ q₁ p₂ q₂ : BraidSpace) (θ : ℝ) :=
  cutShift a u b (θ • p₁) (θ • q₁) (θ • p₂) (θ • q₂)

theorem cutVariation_identity (q₁ q₂ : BraidSpace) (w : RationalTrajectory)
    (a u b : ℚ) (θ : ℝ) :
    cutVariation a u b q₁ q₂ w θ =
      (affinePotential (θ • q₁) w u - affinePotential (θ • q₁) w a) +
      (affinePotential (θ • q₂) w b - affinePotential (θ • q₂) w u) := by
  rw [cutVariation,actionCutSlope,cutEnergy,affinePotential_scalar,affinePotential_scalar]
  ring

theorem cutAction_shift (ha : a ≤ u) (hb : u ≤ b)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂))
    (V : RationalField × RationalField) (θ : ℝ) (w : RationalTrajectory) (D : ℝ) :
    CutAction (velocityShift a u b p₁ q₁ p₂ q₂ θ V) a u b (w + θ • w₀) D ↔
      CutAction V a u b w (D - cutVariation a u b q₁ q₂ w θ) := by
  simp only [CutAction,velocityShift,cutShift,affine_local_action ha h₁,
    affine_local_action hb h₂,cutVariation_identity]
  constructor
  · rintro ⟨D₁,D₂,hl,hr,hd⟩
    exact ⟨_,_,hl,hr,by linarith only [hd]⟩
  rintro ⟨D₁,D₂,hl,hr,hd⟩
  refine ⟨D₁ + (affinePotential (θ • q₁) w u - affinePotential (θ • q₁) w a),
    D₂ + (affinePotential (θ • q₂) w b - affinePotential (θ • q₂) w u),?_,?_,?_⟩
  · rwa [add_sub_cancel_right]
  · rwa [add_sub_cancel_right]
  linarith only [hd]

theorem actionCutSlope_shift (a u b : ℚ) (q₁ q₂ : BraidSpace)
    (w w₀ : RationalTrajectory) (θ : ℝ) :
    actionCutSlope a u b q₁ q₂ (w+θ • w₀) =
      actionCutSlope a u b q₁ q₂ w + θ*actionCutSlope a u b q₁ q₂ w₀ := by
  simp only [actionCutSlope,Pi.add_apply,Pi.smul_apply,add_sub_add_comm,
    ← smul_sub,inner_add_left,real_inner_smul_left]
  ring

end FPP3
