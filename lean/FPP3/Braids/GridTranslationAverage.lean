module

public import FPP3.Braids.GridTranslationReward
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Expected jump rewards in the translated white noise
-/

@[expose] public section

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

noncomputable def recordJumpMean (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel) : ℝ :=
  ∫ ω, recordJump hf hσ hb L M j i r R k ω ∂μ

theorem grid_translation_average (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (ha : 0 < a)
    (h : CriticalRecords P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R)
    (j : ℕ) (k : BraidLabel)
    (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) :
    (∫⁻ ω, ENNReal.ofReal (recordJump hf hσ hb L M j i r R k (whiteAct g ω)) ∂μ) =
      ENNReal.ofReal (recordJumpMean μ hf hσ hb L M j i r R k) := by
  have hm := recordJump_measurable hf hσ hb ha L M j i hr R k
  have hp := white_motion_preserving hμ g
  have he := hm.ennreal_ofReal
  rw [← lintegral_map he hp.measurable,hp.map_eq,recordJumpMean,
    ofReal_integral_eq_lintegral_ofReal (recordJump_integrable hμ hf hσ hb ha h i hr hR j k)
      (ae_of_all _ fun ω => (recordJump_pos _ _ _ _ _ _ _ _ _ _ ω).le)]

end FPP3
