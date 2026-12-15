module

public import FPP3.Braids.RationalIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Real expectation bounds for nonnegative continuous functions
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

theorem rational_nonnegative_expectation (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hF' : ∀ X, 0 ≤ F₀ X)
    (h : ∀ᶠ j in atTop, Integrable (fun ω => F₀ (recordRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, F₀ (recordRational hf hσ hb L M j ω) ∂μ) ≤ K) :
    Integrable F₀ (ν : Measure RationalField) ∧ (∫ X, F₀ X ∂(ν : Measure RationalField)) ≤ K := by
  obtain ⟨j,_,hj⟩ := h.exists
  have hK := (integral_nonneg (fun _ => hF' _)).trans hj
  have hh : (∫⁻ X, ENNReal.ofReal (F₀ X) ∂(ν : Measure RationalField)) ≤ ENNReal.ofReal K := by
    refine rational_lintegral_bound hμ hf hσ ha hb hφ hν hF hF' ?_
    filter_upwards [h] with i hi
    rw [← ofReal_integral_eq_lintegral_ofReal hi.1 (ae_of_all _ fun _ => hF' _)]
    exact ENNReal.ofReal_le_ofReal hi.2
  have he : 0 ≤ᵐ[(ν : Measure RationalField)] F₀ := ae_of_all _ hF'
  have hm := hF.measurable.aestronglyMeasurable (μ := (ν : Measure RationalField))
  exact ⟨⟨hm,(hasFiniteIntegral_iff_ofReal he).mpr (hh.trans_lt ENNReal.ofReal_lt_top)⟩,
    (integral_eq_lintegral_of_nonneg_ae he hm).trans_le
      (ENNReal.toReal_le_of_le_ofReal hK hh)⟩

end FPP3
