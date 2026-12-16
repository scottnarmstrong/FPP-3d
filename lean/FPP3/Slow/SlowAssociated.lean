module

public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.ContinuumAssociation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Positive association of the limiting law
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {Y : RationalField} {A' : Set RationalField}

theorem slowField_order (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < slowScale M j (L j)) {ω ω' : WhiteNoiseConfig (Pt 2)}
    (hd : DensityOrder univ (convolutionDensity f σ ω) (convolutionDensity f σ ω')) :
    FieldLe (slowRational hf hσ hb L M j ω) (slowRational hf hσ hb L M j ω') := by
  intro i w
  refine div_le_div_of_nonneg_right (sub_le_sub ?_ le_rfl) hQ.le
  exact passageTime_mono (M := b) (ρ := convolutionDensity f σ ω)
    (σ := convolutionDensity f σ ω') (fun _ => ha.le.trans (hb _).1) (fun _ => (hb _).2)
    (fun z => hd z (subset_univ _))

theorem slowField_lower (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < slowScale M j (L j)) (ha' : LowerObservation orderObservations A) :
    DecreasingEvent f σ univ (slowRational hf hσ hb L M j ⁻¹' A) :=
  fun _ _ hd => lowerField_iff.mpr ha' _ _ (slowField_order hf hσ ha hb hQ hd)

theorem slow_associated (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hQ : 0 < slowScale M j (L j)) :
    LowerAssociated (slowLawAt hμ hf hσ ha hb L M j : Measure RationalField)
      orderObservations := by
  intro A B hA hB ha' hb'
  have hg := slowRational_measurable hf hσ ha hb L M j
  have hh := regional_harris hμ hf₀ hf hσ hm (hg hA) (hg hB)
    (slowField_lower hf hσ ha hb hQ ha') (slowField_lower hf hσ ha hb hQ hb')
  simp only [measureReal_def,slowLawAt_measure,Measure.map_apply hg hA,
    Measure.map_apply hg hB,Measure.map_apply hg (hA.inter hB),preimage_inter]
  exact hh

theorem slow_limit_associated (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L)
    (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) :
    RationalAssociated ν := by
  refine association_limit orderObservations_continuous hν ?_
  exact Eventually.of_forall fun j => slow_associated hμ hf hσ ha hb hf₀ hm
    (slowScale_pos h.1 _ (slow_length_pos h (φ j)))

end FPP3
