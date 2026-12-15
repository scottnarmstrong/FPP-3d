module

public import FPP3.Braids.GridPairImage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The free jump reward on an original record field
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

noncomputable def recordJump (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel)
    (ω : WhiteNoiseConfig (Pt 2)) : ℝ :=
  jumpReward i r R k (recordRational hf hσ hb L M j ω)

theorem recordJump_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ha : 0 < a) (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep) (hr : 0 ≤ r)
    (R : ℝ) (k : BraidLabel) :
    Measurable (recordJump hf hσ hb L M j i r R k) :=
  (jumpReward_continuous i hr R k).measurable.comp
    (recordRational_measurable hf hσ ha hb L M j)

theorem recordJump_pos (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel)
    (ω : WhiteNoiseConfig (Pt 2)) :
    0 < recordJump hf hσ hb L M j i r R k ω := jumpReward_pos _ _ _ _ _

theorem record_jump_formula (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep) (R : ℝ)
    (ω : WhiteNoiseConfig (Pt 2)) (x y : BraidSpace) :
    -R * (recordRational hf hσ hb L M j ω i (x,y)) =
      R * (stepSize i * L j - passageTime (convolutionDensity f σ ω)
        (recordPoint L M j (stepStart i) x) (recordPoint L M j (stepEnd i) y)) /
        recordScale M j (L j) := by
  change -R * ((passageTime _ _ _ - stepSize i * L j) / recordScale M j (L j)) = _
  unfold recordPoint
  ring

end FPP3
