module

public import FPP3.Braids.JumpBoxChord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The jump box meets the physical moment threshold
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

theorem jump_box_threshold (h : CriticalRecords P F M L) (r : ℝ) (hN : 1 ≤ N) :
    ∀ᶠ j in atTop, 16 * (2 * √2 * (r*recordWidth M j (L j))) ≤ L j / N := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have he := (critical_width_ratio h).const_mul (16 * 2 * √2 * r)
  rw [mul_zero] at he
  filter_upwards [he.eventually (ge_mem_nhds (by positivity : 0 < (1:ℝ)/N))] with j hj
  rw [← mul_div_assoc,div_le_iff₀ (critical_length_pos h j),one_div,inv_mul_eq_div] at hj
  linarith only [hj]

theorem jump_box_radius_sq (h : CriticalRecords P F M L) (r : ℝ) (j : ℕ) :
    (2 * √2 * (r*recordWidth M j (L j))) ^ 2 = (8*r^2) * L j * recordScale M j (L j) := by
  rw [mul_pow,mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2),mul_pow,
    recordWidth_square h.1 j (critical_length_pos h j)]
  ring

theorem jumpBox_admissible (h : CriticalRecords P F M L) (hr : 0 ≤ r)
    (hk : r*recordWidth M j (L j) * zNorm k ≤ stepSize i*L j/2) :
    (jumpBox L M j i r k).IsAdmissible (stepSize i*L j) (r*recordWidth M j (L j)) 1 := by
  have hp := critical_length_pos h j
  apply gridPair_isAdmissible (mul_pos (stepSize_pos i) hp)
    (mul_nonneg hr (recordWidth_pos h.1 _ hp).le)
  rwa [sub_zero]

end FPP3
