module

public import FPP3.Braids.GaussianJumpTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The deterministic cutoff disappears for every fixed jump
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

theorem eventual_moderate_jump (h : CriticalRecords P F M L)
    (i : RationalStep) (r : ℝ) (k : BraidLabel) :
    ∀ᶠ j in atTop, r*recordWidth M j (L j) * zNorm k ≤ stepSize i*L j/2 := by
  have he := (critical_width_ratio h).const_mul (r*zNorm k)
  rw [mul_zero] at he
  filter_upwards [he.eventually (ge_mem_nhds (half_pos (stepSize_pos i)))] with j hj
  rw [← mul_div_assoc,div_le_iff₀ (critical_length_pos h j)] at hj
  linarith only [hj]

theorem recordJumpWeight_eventually (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (h : CriticalRecords P F M L)
    (i : RationalStep) (r R : ℝ) (k : BraidLabel) :
    (fun j => recordJumpWeight μ hf hσ hb L M j i r R k) =ᶠ[atTop]
      (fun j => recordJumpMean μ hf hσ hb L M j i r R k) := by
  filter_upwards [eventual_moderate_jump h i r k] with j hj
  exact ite_eq_left hj

end FPP3
