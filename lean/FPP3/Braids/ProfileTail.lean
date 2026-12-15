module

public import FPP3.Braids.ProfileReadiness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Negligible failure probability for the two profile estimates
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


def ProfilePowers (ν : ProbabilityMeasure RationalField) (ρ α γ : ℝ) : Prop :=
  ∀ M : ℝ, 0 ≤ M → ∀ᶠ n : ℕ in atTop,
    (ν : Measure RationalField).real
      {X | ¬MeshProfiles X n (meshSteepness α (dyadicSize n)) (meshEntrance ν ρ γ n)
        (meshPrice ν ρ (2*γ+1) n)} ≤ (dyadicSize n)^M

theorem profile_powers (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hα : 0 ≤ α) :
    ∃ γ : ℝ, 0 ≤ γ ∧ ProfilePowers ν ρ α γ := by
  obtain ⟨β,hβ,hv,ht⟩ := dyadic_velocity hν hρ hr hα
  obtain ⟨K,hK,hh⟩ := hν.1.mesh_budget
  obtain ⟨γ,hγ,he⟩ := profile_readiness hν hr hα hβ hK hv
  refine ⟨γ,hγ,fun M hM => ?_⟩
  have hn := hh.add (MeshNegligible.log_square (by norm_num : (0:ℝ) < 15000))
  filter_upwards [he,ht,dyadicSize_small.eventually (hn M hM)] with n he' ht' hn'
  have hu := failure_pair (le_refl ((ν : Measure RationalField).real
    {X | ¬UnitEnvelope X (meshBudget K (dyadicSize n))})) ht'
  refine le_trans ?_ (hu.trans hn')
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1.regular] with X hX
  exact fun h ⟨h₁,h₂⟩ => h (he'.2 X hX h₁ h₂)

end FPP3
