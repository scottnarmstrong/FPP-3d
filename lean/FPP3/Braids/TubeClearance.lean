module

public import FPP3.Braids.ShiftedAxis
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Loss of clearance forces a large squared transverse displacement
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
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

theorem loss_of_clearance {V : ℝ} (h : CriticalRecords P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (hV : 0 ≤ V) (hH : 0 ≤ H)
    (hz : ∀ z, passageTime ρ u₁ z + passageTime ρ z u₂ ≤ passageTime ρ u₁ u₂ + 1 →
      ‖Pt.tr ((physicalShift L M j t v).symm z)‖ ^ 2 ≤ ((u-t)*L j) * V)
    (hC : ¬ PriceClearance (transverseTube (recordWidth M j (L j)) H v) ρ u₁ u₂) :
    H^2 ≤ d / recordScale M j (L j) * V := by
  refine le_of_not_gt fun h' => hC ?_
  intro z he
  apply transverseTube_clearance
  refine le_of_not_gt fun hl' => ?_
  have hl := critical_length_pos h j
  have hw := recordWidth_pos h.1 j hl
  have hq := recordScale_pos h.1 j hl
  have hk := hz z he
  rw [physicalShift_radius] at hk
  have hh := (pow_le_pow_left₀ (mul_nonneg hH hw.le) hl'.le 2).trans hk
  rw [mul_pow,recordWidth_square h.1 j hl] at hh
  apply h'.not_ge
  rw [div_mul_eq_mul_div,le_div_iff₀ hq]
  exact le_of_mul_le_mul_left
    (by linarith only [hh,mul_le_mul_of_nonneg_right (window_length h hc hs j).2.2 hV]) hl

end FPP3
