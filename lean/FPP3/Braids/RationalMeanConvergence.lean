module

public import FPP3.Braids.NonnegativeConvergence
public import FPP3.Braids.RationalObservations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Expectation convergence on the rational skeleton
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
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}
variable {G₀ : RationalField → ℝ}

theorem rational_mean_convergence (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (h₀ : ∀ X, 0 ≤ F₀ X)
    (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (recordRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (recordRational hf hσ hb L M j ω) ∂μ) ≤ K) :
    Integrable F₀ (ν : Measure RationalField) ∧
      Tendsto (fun j => ∫ ω, F₀ (recordRational hf hσ hb L M (φ j) ω) ∂μ) atTop
        (𝓝 (∫ X, F₀ X ∂(ν : Measure RationalField))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hg (X) := (sq_nonneg _).trans (hs X)
  obtain ⟨hi,he⟩ := rational_nonnegative_expectation hμ hf hσ ha hb hφ hν hG hg hK
  exact ⟨integrable_quadratic hF.measurable hi hs,
    nonnegative_convergence (fun j => recordRational_measurable hf hσ ha hb L M (φ j))
      (rational_distribution hμ hf hσ ha hb hν) hF h₀ hs
      (hφ.tendsto_atTop.eventually hK) hi he⟩

end FPP3
