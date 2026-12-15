module

public import FPP3.Braids.GridTranslationAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A concrete majorant of physical jump rewards with the moderate-slope cutoff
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

noncomputable def recordJumpWeight (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel) : ℝ :=
  if r*recordWidth M j (L j) * zNorm k ≤ stepSize i*L j/2 then
    recordJumpMean μ hf hσ hb L M j i r R k else 0

theorem recordJumpWeight_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep) (r R : ℝ) (k : BraidLabel) :
    0 ≤ recordJumpWeight μ hf hσ hb L M j i r R k := by
  unfold recordJumpWeight
  split_ifs
  · exact integral_nonneg (fun _ => (recordJump_pos _ _ _ _ _ _ _ _ _ _ _).le)
  exact le_rfl

theorem physical_jump_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : CriticalRecords P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R) (j : ℕ) :
    ∀ n : ℕ, ∀ k k' : BraidLabel, r*recordWidth M j (L j) * zNorm (k'-k) ≤ stepSize i*L j/2 →
      ∃ Z : WhiteNoiseConfig (Pt 2) → ℝ≥0∞,
        (∫⁻ ω, Z ω ∂μ) ≤ ENNReal.ofReal (recordJumpWeight μ hf hσ hb L M j i r R (k'-k)) ∧
        ∀ ω, ∀ u ∈ (gridPair (stepSize i*L j) (r*recordWidth M j (L j)) n k k').first,
          ∀ w ∈ (gridPair (stepSize i*L j) (r*recordWidth M j (L j)) n k k').second,
          ENNReal.ofReal (exp (R * (stepSize i*L j -
            passageTime (convolutionDensity f σ ω) u w) / recordScale M j (L j))) ≤ Z ω := by
  intro n k k' hk
  let g := recordGrid L M j i r n k
  refine ⟨fun ω => ENNReal.ofReal (recordJump hf hσ hb L M j i r R (k'-k) (whiteAct g.symm ω)),?_,?_⟩
  · rw [recordJumpWeight,ite_eq_left hk]
    exact (grid_translation_average hμ hf hσ hb ha h i hr hR j _ g.symm).le
  intro ω u hu w hw
  exact ENNReal.ofReal_le_ofReal (grid_translation_reward hrad hf hσ hb h i hr hR j n k k'
    ω u hu w hw)

end FPP3
