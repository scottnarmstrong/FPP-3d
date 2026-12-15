module

public import FPP3.Braids.ViolationScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cost and disjoint-occurrence thresholds on a selected level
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
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}
variable {ζ : ℝ}

def SmallViolations (ν : ProbabilityMeasure RationalField) (H ε ζ δ : ℝ) : Prop :=
  ∀ o : ℚ,
    (ν : Measure RationalField).real (fastViolation o (3*H) ((1+ζ)*H)) ≤ δ*unitTail ν H ∧
    ((ν : Measure RationalField).real (fastHit (stepsAt o) (3*H) ((1-ε)*H)))^2 ≤
      δ*unitTail ν H

theorem violation_levels (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hε : 0 < ε) (hζ : 0 < ζ) (hδ : 0 < δ) (hK : 0 < K) :
    ∀ᶠ H : ℝ in atTop, ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν ρ i → LevelPair (unitRate (scaleLaw ν ρ i)) H ε ζ K →
        SmallViolations (scaleLaw ν ρ i) H ε ζ δ := by
  obtain ⟨f,hf,hf',hh⟩ := uniform_violation hρ hr
  filter_upwards [hh,suppression_factors hf hK hδ,eventually_ge_atTop (2:ℝ),
    eventually_ge_atTop (24/ε),eventually_ge_atTop (48/ζ)]
    with H hH hs h₂ he hz
  intro ν hν i hi hl o
  have hp := unitTail_nonneg (scaleLaw ν ρ i) H
  have hu := hH ν hν i hi o
  obtain ⟨h₁,h₃⟩ := level_probabilities hν hρ hr hi h₂ hK hl
  obtain ⟨hs₁,hs₂,hs₃,hs₄⟩ := hs
  constructor
  · have hc : (1+ζ/2)*H ≤ (1+ζ)*H-24 := by linarith only [(div_le_iff₀ hζ).mp hz]
    exact (hu _ _ hc).trans (upper_suppression hp (hf' H) hs₁ hs₃ h₃)
  have hc : (1-2*ε)*H ≤ (1-ε)*H-24 := by linarith only [(div_le_iff₀ hε).mp he]
  exact (pow_le_pow_left₀ measureReal_nonneg
    ((measureReal_mono subset_union_left).trans (hu _ _ hc)) 2).trans
      (lower_suppression hp (unitTail_le_one _ _) hs₂ hs₄ h₁)

theorem small_violation_choice (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε ≤ ε₀ → ∀ ζ : ℝ, 0 < ζ → ζ ≤ 1/2 →
      ∀ δ : ℝ, 0 < δ → ∀ᶠ S : ℝ in atTop, ∃ U : ℝ,
        ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
        ∀ i, NearRecord ν ρ i → ∃ H ∈ Icc S U, SmallViolations (scaleLaw ν ρ i) H ε ζ δ := by
  obtain ⟨ε₀,h₀,he⟩ := record_levels hρ hr
  refine ⟨ε₀,h₀,?_⟩
  intro ε hε hε' ζ hζ hζ' δ hδ
  obtain ⟨K,hK,hh⟩ := he ζ hζ hζ'
  obtain ⟨T,ht⟩ := eventually_atTop.1 (violation_levels hρ hr hε hζ hδ hK)
  filter_upwards [hh,eventually_ge_atTop T] with S hS hs
  obtain ⟨U,hU⟩ := hS
  refine ⟨U,?_⟩
  intro ν hν i hi
  obtain ⟨H,hH,hl⟩ := hU ν hν i hi
  exact ⟨H,hH,ht H (hs.trans hH.1) ν hν i hi (hl ε hε')⟩

end FPP3
