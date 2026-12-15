module

public import FPP3.Braids.TiltedExpectation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Eliminating the quadratic allowance from a limiting expectation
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

theorem small_allowance (K : ℝ) (hδ : 0 < δ) :
    ∃ ε : ℝ, 0 < ε ∧ ε*K ≤ δ := by
  have hh : 0 < |K|+1 := by positivity
  refine ⟨δ/(|K|+1),div_pos hδ hh,?_⟩
  have hk : K ≤ |K|+1 := (le_abs_self K).trans (le_add_of_nonneg_right zero_le_one)
  exact (mul_le_mul_of_nonneg_left hk (div_pos hδ hh).le).trans_eq (div_mul_cancel₀ _ hh.ne')

theorem rational_upper_expectation (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (recordRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (recordRational hf hσ hb L M j ω) ∂μ) ≤ K)
    (hA : ∀ᶠ j in atTop, (∫ ω, F₀ (recordRational hf hσ hb L M j ω) ∂μ) ≤ A) :
    Integrable F₀ (ν : Measure RationalField) ∧ (∫ X, F₀ X ∂(ν : Measure RationalField)) ≤ A := by
  have hg (X) := (sq_nonneg _).trans (hs X)
  have he := rational_nonnegative_expectation hμ hf hσ ha hb hφ hν hG hg hK
  have hi := integrable_quadratic hF.measurable he.1 hs
  refine ⟨hi,le_of_forall_pos_le_add ?_⟩
  intro δ hδ
  obtain ⟨ε,hε,hδ'⟩ := small_allowance K hδ
  have hh := rational_allowance hμ hf hσ ha hb hφ hν hF hG hs hK hA hε
  rw [(allowance_integral ε hi he.1).2] at hh
  have hp : 0 ≤ (∫ X, G₀ X ∂(ν : Measure RationalField)) := integral_nonneg hg
  linarith only [hh,hδ',mul_nonneg hε.le hp]

end FPP3
