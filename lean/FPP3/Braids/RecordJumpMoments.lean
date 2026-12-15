module

public import FPP3.Braids.EventualModerate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every fixed-label Laplace reward has a uniform expectation bound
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
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}

theorem record_jump_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R)
    (k : BraidLabel) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop,
      Integrable (recordJump hf hσ hb L M j i r R k) μ ∧ recordJumpMean μ hf hσ hb L M j i r R k ≤ K := by
  obtain ⟨c,K,_,hK,hh⟩ := gaussian_jump_tail hμ hrad hf hσ ha hb hX h i hr hR
  refine ⟨K * exp (-c * zNorm k ^ 2),by positivity,?_⟩
  filter_upwards [hh,recordJumpWeight_eventually μ hf hσ hb h i r R k] with j hj he
  exact ⟨recordJump_integrable hμ hf hσ hb ha h i hr.le hR j k,he.symm.trans_le (hj k)⟩

end FPP3
