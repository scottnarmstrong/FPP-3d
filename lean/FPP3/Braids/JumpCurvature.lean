module

public import FPP3.Braids.JumpBoxMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Euclidean jump curvature in units of the record amplitude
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

theorem jump_curvature (h : CriticalRecords P F M L)
    (hr : 0 < r) (hw : 4 * √2 * (r*recordWidth M j (L j)) ≤ stepSize i*L j/128)
    (hk : r*recordWidth M j (L j) * zNorm k ≤ stepSize i*L j/2)
    (hu : u₁ ∈ (jumpBox L M j i r k).first)
    (hv : u₂ ∈ (jumpBox L M j i r k).second) :
    stepSize i * L j +
      recordScale M j (L j) * (r^2/(6*stepSize i)) * (zNorm k ^ 2 - 4) ≤ dist u₁ u₂ := by
  have ht := stepSize_pos i
  have hp := critical_length_pos h j
  have hs := mul_pos ht hp
  have hW := mul_pos hr (recordWidth_pos h.1 j hp)
  have hw' : 4 * √(2:ℕ) * (r*recordWidth M j (L j)) ≤ stepSize i*L j := by
    norm_num only [Nat.cast_ofNat]
    linarith only [hw,hs]
  rw [jumpBox,gridPair_first] at hu
  rw [jumpBox,gridPair_second] at hv
  have hh := dist_gridCube_ge hs hW.le hw' (by rwa [sub_zero]) hu hv
  rw [sub_zero,mul_pow,recordWidth_square h.1 j hp] at hh
  norm_num only [Nat.cast_ofNat] at hh
  refine le_trans (le_of_eq ?_) hh
  field_simp
  ring

end FPP3
