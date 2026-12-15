module

public import FPP3.Braids.RecordJumpBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transporting a physical pair reward by the inverse grid translation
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

noncomputable def recordGrid (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep)
    (r : ℝ) (n : ℕ) (k : BraidLabel) : Pt 2 ≃ᵃⁱ[ℝ] Pt 2 :=
  gridPlacement (L j) (recordWidth M j (L j)) (stepStart i) (stepEnd i) r n k

theorem grid_translation_reward (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : CriticalRecords P F M L) (i : RationalStep) (hr : 0 ≤ r) (hR : 0 < R)
    (j n : ℕ) (k k' : BraidLabel)
    (ω : WhiteNoiseConfig (Pt 2)) :
    ∀ u ∈ (gridPair (stepSize i*L j) (r*recordWidth M j (L j)) n k k').first,
      ∀ w ∈ (gridPair (stepSize i*L j) (r*recordWidth M j (L j)) n k k').second,
      exp (R * (stepSize i*L j-passageTime (convolutionDensity f σ ω) u w) /
        recordScale M j (L j)) ≤
        recordJump hf hσ hb L M j i r R (k'-k) (whiteAct (recordGrid L M j i r n k).symm ω) := by
  intro u hu w hw
  let g := recordGrid L M j i r n k
  have hp := recordWidth_pos h.1 j (critical_length_pos h j)
  rw [stepSize,gridPair_image_first hp] at hu
  rw [stepSize,gridPair_image_second hp] at hw
  obtain ⟨x,hx,rfl⟩ := hu
  obtain ⟨y,hy,rfl⟩ := hw
  have he := le_jumpReward i hr hR
    (recordRational hf hσ hb L M j (whiteAct g.symm ω)) (k := k'-k) (x := x) (y := y) ⟨hx,hy⟩
  rw [record_jump_formula] at he
  have h₀ := white_motion_passage hrad σ g.symm ω
    (g (recordPoint L M j (stepStart i) x)) (g (recordPoint L M j (stepEnd i) y))
  rw [AffineIsometryEquiv.symm_apply_apply,AffineIsometryEquiv.symm_apply_apply] at h₀
  rw [h₀] at he
  exact he

end FPP3
