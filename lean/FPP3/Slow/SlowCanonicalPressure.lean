module

public import FPP3.Slow.SlowGridReward
public import FPP3.Slow.SlowJumpTail
public import FPP3.Slow.SlowPressureGrid
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.RecordSummability
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the pressure inequality on the original sequence
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

theorem slow_canonical_pressure_of_summable (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R)
    (hδ : 0 < δ) :
    ∀ᶠ j in atTop, Summable (slowJumpWeight μ hf hσ hb L M j i r R) →
      exp (-δ) ≤ ∑' k, slowJumpWeight μ hf hσ hb L M j i r R k := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  have hb' : X.IsUpperBound b := fun _ _ => (hb _).2
  filter_upwards [slow_pressure hn hb' h (stepSize_pos i) hr hR hδ] with j hj
  intro hs
  have hh : FreeJumpBound X (stepSize i*L j) (r*slowWidth M j (L j))
      (slowScale M j (L j)) R (slowJumpWeight μ hf hσ hb L M j i r R) :=
    slow_physical_jump_bound hμ hrad hf hσ ha hb h i hr.le hR j
  exact hj _ (slowJumpWeight_nonneg μ hf hσ hb L M j i r R) hs hh

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}

theorem slowRecord_summability (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R) :
    ∀ᶠ j in atTop, Summable (slowJumpWeight μ hf hσ hb L M j i r R) := by
  obtain ⟨c,K,hc,_,hh⟩ := slow_gaussian_jump_tail hμ hrad hf hσ ha hb hX h i hr hR
  filter_upwards [hh] with j hj
  exact label_gaussian_domination hc (slowJumpWeight_nonneg μ hf hσ hb L M j i r R) hj

theorem slow_canonical_pressure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R)
    (hδ : 0 < δ) :
    ∀ᶠ j in atTop, exp (-δ) ≤ ∑' k, slowJumpWeight μ hf hσ hb L M j i r R k := by
  filter_upwards [slowRecord_summability hμ hrad hf hσ ha hb hX h i hr hR,
    slow_canonical_pressure_of_summable hμ hrad hf hσ ha hb hX h i hr hR hδ] with _ hh hj
  exact hj hh

end

end FPP3
