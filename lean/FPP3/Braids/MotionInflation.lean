module

public import FPP3.Braids.DyadicPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A logarithmic factor dominating the scaled budgets and initial steepness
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


noncomputable def motionInflation (K C ρ α t : ℝ) :=
  K*(1+t*Real.log 2)^α + 2*K*interpolationFactor ρ C *
    ((1+t*Real.log 2)^2 + 2*(t*Real.log 2) + 16 + 16*(6*t))

theorem powerBound_dyadicLog : PowerBound (fun t => 1+t*Real.log 2) :=
  powerBound_one.add (powerBound_id.mul (powerBound_const
    (Real.log_nonneg (by norm_num : (1:ℝ) ≤ 2))))

theorem powerBound_motionInflation (hK : 0 ≤ K) (hC : 0 ≤ C) (hρ : 0 < ρ) (hα : 0 ≤ α) :
    PowerBound (motionInflation K C ρ α) := by
  have ht := powerBound_id.mul (powerBound_const (Real.log_nonneg (by norm_num : (1:ℝ) ≤ 2)))
  have hh := powerBound_const (by norm_num : (0:ℝ) ≤ 16)
  have he := interpolationFactor_nonneg hρ hC
  have hp := powerBound_const (by positivity : 0 ≤ 2*K*interpolationFactor ρ C)
  exact ((powerBound_const hK).mul (powerBound_dyadicLog.rpow hα)).add
    (hp.mul ((((powerBound_dyadicLog.pow 2).add (powerBound_two.mul ht)).add hh).add
      (hh.mul ((powerBound_const (by norm_num : (0:ℝ) ≤ 6)).mul powerBound_id))))

theorem motionInflation_eq (K C ρ α : ℝ) (n : ℕ) :
    motionInflation K C ρ α n = K*meshSteepness α (dyadicSize n) +
      2*K*enlargedBudget ρ C (motionConfidence n) (6*n) 0 := by
  rw [motionInflation,meshSteepness,dyadic_meshLog,enlargedBudget_eq,motionConfidence_eq]
  push_cast
  ring

theorem dyadic_steepness_upper (hα : 0 ≤ α) :
    ∀ᶠ n : ℕ in atTop, meshSteepness α (dyadicSize n) ≤ (2:ℝ)^n := by
  filter_upwards [(powerBound_dyadicLog.rpow hα).dyadic_le] with n hn
  rwa [meshSteepness,dyadic_meshLog]

end FPP3
