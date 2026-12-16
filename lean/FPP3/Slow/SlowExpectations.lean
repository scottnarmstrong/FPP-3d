module

public import FPP3.Slow.SlowRational
public import FPP3.Braids.ExpectationTransfer
public import FPP3.Braids.RationalMeanConvergence
public import FPP3.Braids.RationalOrlicz
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weak convergence and integrals at slow records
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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {G₀ : RationalField → ℝ} {A : ℝ}

theorem slow_rational_nonnegative_expectation (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hF' : ∀ X, 0 ≤ F₀ X)
    (h : ∀ᶠ j in atTop, Integrable (fun ω => F₀ (slowRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, F₀ (slowRational hf hσ hb L M j ω) ∂μ) ≤ K) :
    Integrable F₀ (ν : Measure RationalField) ∧ (∫ X, F₀ X ∂(ν : Measure RationalField)) ≤ K := by
  obtain ⟨j,_,hj⟩ := h.exists
  have hK := (integral_nonneg (fun _ => hF' _)).trans hj
  have hh : (∫⁻ X, ENNReal.ofReal (F₀ X) ∂(ν : Measure RationalField)) ≤ ENNReal.ofReal K := by
    refine slow_rational_lintegral_bound hμ hf hσ ha hb hφ hν hF hF' ?_
    filter_upwards [h] with i hi
    rw [← ofReal_integral_eq_lintegral_ofReal hi.1 (ae_of_all _ fun _ => hF' _)]
    exact ENNReal.ofReal_le_ofReal hi.2
  have he : 0 ≤ᵐ[(ν : Measure RationalField)] F₀ := ae_of_all _ hF'
  have hm := hF.measurable.aestronglyMeasurable (μ := (ν : Measure RationalField))
  exact ⟨⟨hm,(hasFiniteIntegral_iff_ofReal he).mpr (hh.trans_lt ENNReal.ofReal_lt_top)⟩,
    (integral_eq_lintegral_of_nonneg_ae he hm).trans_le
      (ENNReal.toReal_le_of_le_ofReal hK hh)⟩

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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

theorem slow_rational_isOs (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀)
    (h : ∀ᶠ j in atTop, IsOs μ 1 θ (fun ω => F₀ (slowRational hf hσ hb L M j ω))) :
    IsOs (ν : Measure RationalField) 1 θ F₀ := by
  refine ⟨hF.measurable.aemeasurable,?_⟩
  simp only [rpow_one]
  have hc : Continuous fun X => exp (max (F₀ X) 0 / θ) :=
    continuous_exp.comp ((hF.max continuous_const).div_const θ)
  refine slow_rational_lintegral_bound hμ hf hσ ha hb hφ hν hc (fun _ => (exp_pos _).le) ?_
  filter_upwards [h] with j hj
  simpa only [rpow_one] using hj.2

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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {G₀ : RationalField → ℝ} {A : ℝ}

theorem slow_rational_allowance (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (slowRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (slowRational hf hσ hb L M j ω) ∂μ) ≤ K)
    (hA : ∀ᶠ j in atTop, (∫ ω, F₀ (slowRational hf hσ hb L M j ω) ∂μ) ≤ A) (hε : 0 < ε) :
    (∫ X, 1/ε + ε*G₀ X + F₀ X ∂(ν : Measure RationalField)) ≤ 1/ε + ε*K + A := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hc : Continuous fun X => 1/ε + ε*G₀ X + F₀ X :=
    (continuous_const.add (continuous_const.mul hG)).add hF
  apply And.right (a := Integrable (fun X => 1/ε + ε*G₀ X + F₀ X) (ν : Measure RationalField))
  refine slow_rational_nonnegative_expectation hμ hf hσ ha hb hφ hν hc
    (fun X => quadratic_allowance hε (hs X)) ?_
  filter_upwards [hK,hA] with j hj ha'
  have hm := slowRational_measurable hf hσ ha hb L M j
  have hf' : Measurable (fun ω => F₀ (slowRational hf hσ hb L M j ω)) := hF.measurable.comp hm
  have hi := integrable_quadratic hf' hj.1 (fun _ => hs _)
  have he := allowance_integral ε hi hj.1
  exact ⟨he.1,he.2.trans_le (add_le_add (add_le_add le_rfl
    (mul_le_mul_of_nonneg_left hj.2 hε.le)) ha')⟩

theorem slow_rational_upper_expectation (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (slowRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (slowRational hf hσ hb L M j ω) ∂μ) ≤ K)
    (hA : ∀ᶠ j in atTop, (∫ ω, F₀ (slowRational hf hσ hb L M j ω) ∂μ) ≤ A) :
    Integrable F₀ (ν : Measure RationalField) ∧ (∫ X, F₀ X ∂(ν : Measure RationalField)) ≤ A := by
  have hg (X) := (sq_nonneg _).trans (hs X)
  have he := slow_rational_nonnegative_expectation hμ hf hσ ha hb hφ hν hG hg hK
  have hi := integrable_quadratic hF.measurable he.1 hs
  refine ⟨hi,le_of_forall_pos_le_add ?_⟩
  intro δ hδ
  obtain ⟨ε,hε,hδ'⟩ := small_allowance K hδ
  have hh := slow_rational_allowance hμ hf hσ ha hb hφ hν hF hG hs hK hA hε
  rw [(allowance_integral ε hi he.1).2] at hh
  have hp : 0 ≤ (∫ X, G₀ X ∂(ν : Measure RationalField)) := integral_nonneg hg
  linarith only [hh,hδ',mul_nonneg hε.le hp]

theorem slow_rational_lower_expectation (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (slowRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (slowRational hf hσ hb L M j ω) ∂μ) ≤ K)
    (hA : ∀ᶠ j in atTop, A ≤ (∫ ω, F₀ (slowRational hf hσ hb L M j ω) ∂μ)) :
    A ≤ (∫ X, F₀ X ∂(ν : Measure RationalField)) := by
  have hn : Continuous fun X => -F₀ X := hF.neg
  have hs' (X) : (-F₀ X)^2 ≤ G₀ X := by rw [neg_sq]; exact hs X
  have hh : ∀ᶠ j in atTop, (∫ ω, -F₀ (slowRational hf hσ hb L M j ω) ∂μ) ≤ -A := by
    filter_upwards [hA] with j hj
    rw [integral_neg,neg_le_neg_iff]
    exact hj
  have he := (slow_rational_upper_expectation hμ hf hσ ha hb hφ hν hn hG hs' hK hh).2
  rwa [integral_neg,neg_le_neg_iff] at he

theorem slow_rational_exact_expectation (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (slowRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (slowRational hf hσ hb L M j ω) ∂μ) ≤ K)
    (hA : ∀ᶠ j in atTop, (∫ ω, F₀ (slowRational hf hσ hb L M j ω) ∂μ) = A) :
    Integrable F₀ (ν : Measure RationalField) ∧ (∫ X, F₀ X ∂(ν : Measure RationalField)) = A := by
  obtain ⟨hi,hu⟩ := slow_rational_upper_expectation hμ hf hσ ha hb hφ hν hF hG hs hK
    (hA.mono fun _ he => he.le)
  exact ⟨hi,le_antisymm hu (slow_rational_lower_expectation hμ hf hσ ha hb hφ hν hF hG hs hK
    (hA.mono fun _ he => he.ge))⟩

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
variable {R : ℝ}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}
variable {G₀ : RationalField → ℝ}

theorem slow_rational_mean_convergence (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (h₀ : ∀ X, 0 ≤ F₀ X)
    (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (slowRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (slowRational hf hσ hb L M j ω) ∂μ) ≤ K) :
    Integrable F₀ (ν : Measure RationalField) ∧
      Tendsto (fun j => ∫ ω, F₀ (slowRational hf hσ hb L M (φ j) ω) ∂μ) atTop
        (𝓝 (∫ X, F₀ X ∂(ν : Measure RationalField))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hg (X) := (sq_nonneg _).trans (hs X)
  obtain ⟨hi,he⟩ := slow_rational_nonnegative_expectation hμ hf hσ ha hb hφ hν hG hg hK
  exact ⟨integrable_quadratic hF.measurable hi hs,
    nonnegative_convergence (fun j => slowRational_measurable hf hσ ha hb L M (φ j))
      (slow_rational_distribution hμ hf hσ ha hb hν) hF h₀ hs
      (hφ.tendsto_atTop.eventually hK) hi he⟩

end

end FPP3
