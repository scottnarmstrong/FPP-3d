module

public import FPP3.Braids.VelocityChoice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Motion budgets of negligible failure probability in the physical coordinates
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
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem dyadic_velocity (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hα : 0 ≤ α) :
    ∃ β : ℝ, 0 ≤ β ∧
      (∀ᶠ n : ℕ in atTop, meshSteepness α (dyadicSize n) ≤ meshVelocity ν ρ β n) ∧
      ∀ᶠ n : ℕ in atTop,
        (ν : Measure RationalField).real
          {X | ¬MotionBudget X n ((2:ℝ)^(4*n)) (meshVelocity ν ρ β n)} ≤
            15000 * exp (-(meshLog (dyadicSize n))^2) := by
  obtain ⟨K,hK,hh⟩ := gauge_ratio_power hρ hr (by norm_num : (1:ℝ)/2 < 1)
  obtain ⟨C,hC,he⟩ := motion_observations_tail hρ hr
  obtain ⟨β,hβ,hv⟩ := velocity_choice (hh ν hν) hK hC.le hν hρ hr hα
  refine ⟨β,hβ,hv.mono (fun _ hn => hn.1),?_⟩
  filter_upwards [hv] with n hn
  refine (measureReal_mono ?_).trans
    ((he ν hν n (motionConfidence n) (motionConfidence_nonneg n)).trans (motionConfidence_bound n))
  exact fun X h hx => h (hn.2 X hx)

theorem dyadic_velocity_power (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hα : 0 ≤ α) :
    ∃ β : ℝ, 0 ≤ β ∧
      (∀ᶠ n : ℕ in atTop, meshSteepness α (dyadicSize n) ≤ meshVelocity ν ρ β n) ∧
      ∀ M : ℝ, 0 ≤ M → ∀ᶠ n : ℕ in atTop,
        (ν : Measure RationalField).real
          {X | ¬MotionBudget X n ((2:ℝ)^(4*n)) (meshVelocity ν ρ β n)} ≤ (dyadicSize n)^M := by
  obtain ⟨β,hβ,hv,hh⟩ := dyadic_velocity hν hρ hr hα
  refine ⟨β,hβ,hv,fun M hM => ?_⟩
  have he := MeshNegligible.log_square (by norm_num : (0:ℝ) < 15000)
  filter_upwards [hh,dyadicSize_small.eventually (he M hM)] with n hn hn'
  exact hn.trans hn'

end FPP3
