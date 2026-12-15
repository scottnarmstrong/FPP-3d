module

public import FPP3.Braids.RationalTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nonnegative integral bounds under weak convergence of the fields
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

theorem rational_lintegral_bound (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hF' : ∀ X, 0 ≤ F₀ X)
    (h : ∀ᶠ j in atTop, (∫⁻ ω, ENNReal.ofReal (F₀ (recordRational hf hσ hb L M j ω)) ∂μ) ≤ ζ) :
    (∫⁻ X, ENNReal.ofReal (F₀ X) ∂(ν : Measure RationalField)) ≤ ζ := by
  let V := fun j => rationalLaw hμ hf hσ ha hb L M (φ j)
  have hop (G : Set RationalField) (hG : IsOpen G) :
      (ν : Measure RationalField) G ≤ atTop.liminf (fun j => (V j : Measure RationalField) G) :=
    ProbabilityMeasure.le_liminf_measure_open_of_tendsto hν hG
  have hh := lintegral_le_liminf_lintegral_of_forall_isOpen_measure_le_liminf_measure
    hF (show 0 ≤ F₀ from hF') hop
  refine hh.trans (liminf_le_of_frequently_le (Eventually.frequently ?_))
  filter_upwards [hφ.tendsto_atTop.eventually h] with j hj
  change (∫⁻ X, ENNReal.ofReal (F₀ X) ∂(rationalLaw hμ hf hσ ha hb L M (φ j) : Measure RationalField)) ≤ ζ
  rw [rationalLaw_measure,lintegral_map hF.measurable.ennreal_ofReal
    (recordRational_measurable hf hσ ha hb L M (φ j))]
  exact hj

end FPP3
