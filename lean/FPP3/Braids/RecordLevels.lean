module

public import FPP3.Braids.RateLevels
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Amplification and suppression of the two comparison probabilities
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
variable {η : ℝ} {i₀ : RationalStep}
variable {I A : ℝ → ℝ} {S T U V L ξ ζ : ℝ}

theorem record_levels (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ζ : ℝ, 0 < ζ → ζ ≤ 1/2 →
      ∃ c : ℝ, 0 < c ∧ ∀ᶠ S : ℝ in atTop, ∃ U : ℝ,
        ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
        ∀ i, NearRecord ν ρ i →
        ∃ H ∈ Icc S U, ∀ ε : ℝ, ε ≤ ε₀ →
          LevelPair (unitRate (scaleLaw ν ρ i)) H ε ζ c := by
  obtain ⟨K,α,T,hK,ha,hT,hh⟩ := rate_growth hρ hr
  obtain ⟨ε₀,hε,he⟩ := rate_levels hK ha hT
  refine ⟨ε₀,hε,?_⟩
  intro ζ hζ hζ'
  obtain ⟨c,hc,h⟩ := he ζ hζ hζ'
  refine ⟨c,hc,?_⟩
  filter_upwards [eventually_ge_atTop T] with S hS
  obtain ⟨U,hU⟩ := h S hS
  exact ⟨U,fun ν hν i hi => hU _ (hh ν hν i hi)⟩

theorem level_probabilities (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hi : NearRecord ν ρ i) (hH : 2 ≤ H) (hK : 0 < K)
    (hl : LevelPair (unitRate (scaleLaw ν ρ i)) H ε ζ K) :
    (unitTail (scaleLaw ν ρ i) ((1-2*ε)*H))^2 ≤
        unitTail (scaleLaw ν ρ i) H * exp (-H/4) ∧
      unitTail (scaleLaw ν ρ i) ((1+ζ/2)*H) ≤
        unitTail (scaleLaw ν ρ i) H * exp (-K*H/2) := by
  have hh := unitRate_lower hν hρ hr hi hH
  simp only [unitTail_eq hν hρ hr hi,pow_two,← Real.exp_add,Real.exp_le_exp]
  constructor
  · linarith only [hh,hl.1]
  · linarith only [hl.2,mul_le_mul_of_nonneg_left hh hK.le]

end FPP3
