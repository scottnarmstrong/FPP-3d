module

public import FPP3.Braids.UpperExpectation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Signed expectations and exact normalizations survive the limit
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {G₀ : RationalField → ℝ} {A : ℝ}

theorem rational_lower_expectation (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (recordRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (recordRational hf hσ hb L M j ω) ∂μ) ≤ K)
    (hA : ∀ᶠ j in atTop, A ≤ (∫ ω, F₀ (recordRational hf hσ hb L M j ω) ∂μ)) :
    A ≤ (∫ X, F₀ X ∂(ν : Measure RationalField)) := by
  have hn : Continuous fun X => -F₀ X := hF.neg
  have hs' (X) : (-F₀ X)^2 ≤ G₀ X := by rw [neg_sq]; exact hs X
  have hh : ∀ᶠ j in atTop, (∫ ω, -F₀ (recordRational hf hσ hb L M j ω) ∂μ) ≤ -A := by
    filter_upwards [hA] with j hj
    rw [integral_neg,neg_le_neg_iff]
    exact hj
  have he := (rational_upper_expectation hμ hf hσ ha hb hφ hν hn hG hs' hK hh).2
  rwa [integral_neg,neg_le_neg_iff] at he

theorem rational_exact_expectation (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (recordRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (recordRational hf hσ hb L M j ω) ∂μ) ≤ K)
    (hA : ∀ᶠ j in atTop, (∫ ω, F₀ (recordRational hf hσ hb L M j ω) ∂μ) = A) :
    Integrable F₀ (ν : Measure RationalField) ∧ (∫ X, F₀ X ∂(ν : Measure RationalField)) = A := by
  obtain ⟨hi,hu⟩ := rational_upper_expectation hμ hf hσ ha hb hφ hν hF hG hs hK
    (hA.mono fun _ he => he.le)
  exact ⟨hi,le_antisymm hu (rational_lower_expectation hμ hf hσ ha hb hφ hν hF hG hs hK
    (hA.mono fun _ he => he.ge))⟩

end FPP3
