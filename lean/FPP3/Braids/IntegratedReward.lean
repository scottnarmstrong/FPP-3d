module

public import FPP3.Braids.CenteredRewardBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian summands after integration over white noise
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

theorem integral_preserving_majorant {Y Z : Ω → ℝ} {G : Ω → Ω}
    (hG : MeasurePreserving G P P) (hY : Integrable Y P) (hZ : Integrable Z P)
    (hC : 0 ≤ C) (hB : (∫ ω, Z ω ∂P) ≤ B) (h : ∀ ω, Y ω ≤ C * Z (G ω)) :
    (∫ ω, Y ω ∂P) ≤ C * B := by
  have hm : AEStronglyMeasurable Z (P.map G) := hG.map_eq.symm ▸ hZ.aestronglyMeasurable
  have ht := integral_map hG.aemeasurable hm
  rw [hG.map_eq] at ht
  have hc : Integrable (fun ω => C * Z (G ω)) P :=
    (hG.integrable_comp_of_integrable hZ).const_mul C
  refine (integral_mono hY hc h).trans ?_
  rw [integral_const_mul,← ht]
  exact mul_le_mul_of_nonneg_left hB hC

theorem integrated_reward (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hR : 0 < R)
    (h : CriticalRecords P F M L)
    (hr : 0 < r) (hw : 4 * √2 * (r*recordWidth M j (L j)) ≤ stepSize i*L j/128)
    (hk : r*recordWidth M j (L j) * zNorm k ≤ stepSize i*L j/2)
    (hI : Integrable (fun ω => exp (R * jumpError f σ L M j i r k ω / recordScale M j (L j))) μ)
    (hK : (∫ ω, exp (R * jumpError f σ L M j i r k ω / recordScale M j (L j)) ∂μ) ≤ K) :
    recordJumpMean μ hf hσ hb L M j i r R k ≤
      exp (4*(R * (r^2/(6*stepSize i)))) * exp (-(R * (r^2/(6*stepSize i))) * zNorm k ^ 2) * K :=
  integral_preserving_majorant (white_motion_preserving hμ (recordGrid L M j i r 0 0))
    (recordJump_integrable hμ hf hσ hb ha h i hr.le hR j k)
    hI (by positivity) hK (centered_reward_bound hrad hf hσ hb hR h hr hw hk)

end FPP3
