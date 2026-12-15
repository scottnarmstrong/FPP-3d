module

public import FPP3.Braids.JumpBoxThreshold
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform exponential moments for all moderate jump boxes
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

theorem jump_box_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop, ∀ k : BraidLabel,
      r*recordWidth M j (L j) * zNorm k ≤ stepSize i*L j/2 →
      Integrable (fun ω => exp (R * jumpError f σ L M j i r k ω / recordScale M j (L j))) μ ∧
        (∫ ω, exp (R * jumpError f σ L M j i r k ω / recordScale M j (L j)) ∂μ) ≤ K := by
  have ht := stepSize_pos i
  obtain ⟨N,K,hN,hK,hh⟩ := original_box_moments hμ hrad hf hσ ha hb hX h ht
    (by positivity : 0 < 2*stepSize i) hR (by positivity : 0 ≤ 8*r^2)
  refine ⟨K,hK,?_⟩
  filter_upwards [hh,critical_grid_width h ht r,jump_box_threshold h r hN] with j hj hw hn
  intro k hk
  have hs := mul_pos ht (critical_length_pos h j)
  obtain ⟨d,e,hd,hd',he,he',ha',hb'⟩ := jump_box_chord hs hw hn
    (jumpBox_admissible h hr.le hk)
  exact hj d _ _ _ e _ _ ⟨hd,by linarith only [hs,hd']⟩
    (jump_box_radius_sq h r j).le he he' ha' hb'

end FPP3
