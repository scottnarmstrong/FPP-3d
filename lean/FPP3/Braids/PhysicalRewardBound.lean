module

public import FPP3.Braids.JumpCurvature
public import FPP3.Braids.JumpExponent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An upper bound on the physical reward at every pair of endpoints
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

theorem physical_reward_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hR : 0 < R)
    (h : CriticalRecords P F M L)
    (hr : 0 < r) (hw : 4 * √2 * (r*recordWidth M j (L j)) ≤ stepSize i*L j/128)
    (hk : r*recordWidth M j (L j) * zNorm k ≤ stepSize i*L j/2)
    (hu : u₁ ∈ (jumpBox L M j i r k).first)
    (hv : u₂ ∈ (jumpBox L M j i r k).second)
    (ω : WhiteNoiseConfig (Pt 2)) :
    exp (R * (stepSize i * L j - passageTime (convolutionDensity f σ ω) u₁ u₂) /
        recordScale M j (L j)) ≤
      exp (4*(R * (r^2/(6*stepSize i)))) * exp (-(R * (r^2/(6*stepSize i))) * zNorm k ^ 2) *
        exp (R * jumpError f σ L M j i r k ω / recordScale M j (L j)) := by
  have hp := critical_length_pos h j
  have hW := mul_pos hr (recordWidth_pos h.1 j hp)
  exact jump_exponent hR (recordScale_pos h.1 j hp) (jump_curvature h hr hw hk hu hv)
    (cube_error_le hf hσ hb (p₀ := jumpBox L M j i r k) hW.le hW.le ω hu hv)

end FPP3
