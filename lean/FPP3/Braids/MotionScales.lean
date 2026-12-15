module

public import FPP3.Braids.ProfileComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform interpolation in the units of every dyadic length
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
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


noncomputable def motionGauge (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (k : ℕ) :=
  gaugeEnvelope ν ρ (dyadicSize k)

noncomputable def motionWidth (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (k : ℕ) :=
  √(dyadicSize k * motionGauge ν ρ k)

noncomputable def motionField (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (k : ℕ) :=
  stretchField (dyadicRat_pos k) (motionWidth ν ρ k) (motionGauge ν ρ k)

noncomputable def motionLaw (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (k : ℕ) :=
  stretchLaw ν (dyadicRat_pos k) (motionWidth ν ρ k) (motionGauge ν ρ k)

theorem motionGauge_pos (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (k : ℕ) :
    0 < motionGauge ν ρ k :=
  gaugeEnvelope_pos hν hr (dyadicSize_pos k) (dyadicSize_le k)

theorem motionWidth_pos (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (k : ℕ) :
    0 < motionWidth ν ρ k :=
  Real.sqrt_pos.mpr (mul_pos (dyadicSize_pos k) (motionGauge_pos hν hr k))

theorem motionWidth_sq (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (k : ℕ) :
    motionWidth ν ρ k ^ 2 = dyadicSize k * motionGauge ν ρ k :=
  Real.sq_sqrt (mul_pos (dyadicSize_pos k) (motionGauge_pos hν hr k)).le

theorem motionField_preserving (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (k : ℕ) :
    MeasurePreserving (motionField ν ρ k) (ν : Measure RationalField)
      (motionLaw ν ρ k : Measure RationalField) :=
  stretch_preserving _ _ _ _

theorem motionLaw_scaled (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (k : ℕ) :
    ScaledModel (motionLaw ν ρ k) ρ := by
  have hh := scaled_model hν hr (dyadicRat_pos k)
    ((dyadicRat_cast k).trans_le (dyadicSize_le k))
  rw [dyadicRat_cast] at hh
  exact hh

def ScaleObservation (ν : ProbabilityMeasure RationalField) (ρ C v : ℝ)
    (k : ℕ) (X : RationalField) : Prop :=
  ∀ i : Fin (2^(k+1)+1), RationalInterpolation (motionField ν ρ k X) ((i.val:ℚ)/2) ρ C v

def MotionObservations (ν : ProbabilityMeasure RationalField) (ρ C v : ℝ)
    (n : ℕ) (X : RationalField) : Prop :=
  ∀ k : ℕ, k ≤ n → ScaleObservation ν ρ C v k X

end FPP3
