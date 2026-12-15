module

public import FPP3.Braids.PhysicalRewardBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A pointwise Gaussian bound on the centered record jump reward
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

theorem centered_reward_bound (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hR : 0 < R)
    (h : CriticalRecords P F M L)
    (hr : 0 < r) (hw : 4 * √2 * (r*recordWidth M j (L j)) ≤ stepSize i*L j/128)
    (hk : r*recordWidth M j (L j) * zNorm k ≤ stepSize i*L j/2)
    (ω : WhiteNoiseConfig (Pt 2)) :
    recordJump hf hσ hb L M j i r R k ω ≤
      exp (4*(R * (r^2/(6*stepSize i)))) * exp (-(R * (r^2/(6*stepSize i))) * zNorm k ^ 2) *
        exp (R * jumpError f σ L M j i r k (whiteAct (recordGrid L M j i r 0 0) ω) / recordScale M j (L j)) := by
  let g := recordGrid L M j i r 0 0
  have hp := recordWidth_pos h.1 j (critical_length_pos h j)
  refine jumpReward_le _ hr.le R k _ ?_
  intro x y hxy
  have hu : g (recordPoint L M j (stepStart i) x) ∈ (jumpBox L M j i r k).first := by
    rw [jumpBox,stepSize,gridPair_image_first hp]
    exact ⟨x,hxy.1,rfl⟩
  have hv : g (recordPoint L M j (stepEnd i) y) ∈ (jumpBox L M j i r k).second := by
    rw [jumpBox,stepSize,gridPair_image_second hp,sub_zero]
    exact ⟨y,hxy.2,rfl⟩
  have he := physical_reward_bound hf hσ hb hR h hr hw hk hu hv (whiteAct g ω)
  rw [white_motion_passage hrad] at he
  rw [record_jump_formula]
  exact he

end FPP3
