module

public import FPP3.Scaling.RealField
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Whole-field laws and rational restrictions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
    {R k l j : ℕ} {D γ : ℝ} {p q : TimePoint}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

noncomputable def realSlowLaw (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters)
    (j : ℕ) : ProbabilityMeasure RealField :=
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  probabilityLaw μ (realSlowField hf hσ hb L M j) (realSlowField_measurable hf hσ ha hb L M j)

theorem realSlow_restriction (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) :
    (realSlowLaw hμ hf hσ ha hb L M j).map restrictTimes =
      slowLawAt hμ hf hσ ha hb L M j := by
  apply ProbabilityMeasure.toMeasure_injective
  change (μ.map (realSlowField hf hσ hb L M j)).map restrictTimes =
    μ.map (slowRational hf hσ hb L M j)
  rw [Measure.map_map restrictTimes_continuous.measurable
    (realSlowField_measurable hf hσ ha hb L M j),restrictTimes_slow]

end FPP3
