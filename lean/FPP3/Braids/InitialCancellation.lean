module

public import FPP3.Braids.HatErrorScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Power-small initial contribution on a confined mesh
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


noncomputable def initialMomentBound (ν : ProbabilityMeasure RationalField) (R : ℝ) :=
  ∫ X, (initialHatBudget 1 1 R (unitBudget X))^2 ∂(ν : Measure RationalField)

theorem initialMomentBound_nonneg (ν : ProbabilityMeasure RationalField) (R : ℝ) :
    0 ≤ initialMomentBound ν R := integral_nonneg fun _ => sq_nonneg _

theorem initial_cancellation (hν : InterpolatedLimit ν) (hN : 0 < N)
    (hℓ : 1 ≤ meshSteepness α h₀) (hl : meshSteepness α h₀ ≤ N)
    (ht : 1/(N:ℝ) ≤ h₀) (hp : ‖p‖ ≤ R) (hδ : 0 < δ) (hs : 5*δ ≤ ‖p‖)
    (hw : Optimum ν (meshSteepness α h₀) p P₀) (he : ‖e₀‖ = 1) (m : ℕ)
    (ha : (ν : Measure RationalField).real {X | ¬InitialControl X α h₀ R δ} ≤
      1 / (N:ℝ)^(2*m+6)) :
    |hatMoment ν N 0 (meshSteepness α h₀) p e₀ P₀| ≤
      (9+3*initialMomentBound ν R)/(N:ℝ)^m := by
  have hn : 1 ≤ (N:ℝ) := by exact_mod_cast hN
  have hm := initialHatBudget_moment hν hn (zero_le_one.trans hℓ) hl ((norm_nonneg p).trans hp)
  have hc := pow_le_pow_right₀ hn (by decide : 4 ≤ 6)
  exact hat_error_power hn m ha (hm.trans (mul_le_mul_of_nonneg_right hc
    (initialMomentBound_nonneg ν R)))
    (initial_hat_estimate hν hN hℓ ht hp hδ hs hw he (by positivity))

end FPP3
