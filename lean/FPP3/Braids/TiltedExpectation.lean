module

public import FPP3.Braids.QuadraticAllowance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weak-limit upper bounds after adding the quadratic allowance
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

theorem rational_allowance (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hG : Continuous G₀) (hs : ∀ X, F₀ X ^ 2 ≤ G₀ X)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G₀ (recordRational hf hσ hb L M j ω)) μ ∧
      (∫ ω, G₀ (recordRational hf hσ hb L M j ω) ∂μ) ≤ K)
    (hA : ∀ᶠ j in atTop, (∫ ω, F₀ (recordRational hf hσ hb L M j ω) ∂μ) ≤ A) (hε : 0 < ε) :
    (∫ X, 1/ε + ε*G₀ X + F₀ X ∂(ν : Measure RationalField)) ≤ 1/ε + ε*K + A := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hc : Continuous fun X => 1/ε + ε*G₀ X + F₀ X :=
    (continuous_const.add (continuous_const.mul hG)).add hF
  apply And.right (a := Integrable (fun X => 1/ε + ε*G₀ X + F₀ X) (ν : Measure RationalField))
  refine rational_nonnegative_expectation hμ hf hσ ha hb hφ hν hc
    (fun X => quadratic_allowance hε (hs X)) ?_
  filter_upwards [hK,hA] with j hj ha'
  have hm := recordRational_measurable hf hσ ha hb L M j
  have hf' : Measurable (fun ω => F₀ (recordRational hf hσ hb L M j ω)) := hF.measurable.comp hm
  have hi := integrable_quadratic hf' hj.1 (fun _ => hs _)
  have he := allowance_integral ε hi hj.1
  exact ⟨he.1,he.2.trans_le (add_le_add (add_le_add le_rfl
    (mul_le_mul_of_nonneg_left hj.2 hε.le)) ha')⟩

end FPP3
