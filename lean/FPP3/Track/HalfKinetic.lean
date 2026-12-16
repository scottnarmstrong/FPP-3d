module

public import FPP3.Track.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison of the two half-interval kinetic costs
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : ℕ}

variable {X Y : RationalField} {x y z : BraidSpace} {p q : ℕ → BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j l M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem track_half_kinetic (hr : 0 < r) (hl : 1 ≤ L)
    (he : A^2/(4*r^4*L) + B^2/(4*r^4*L) ≤
      C^2/(4*r^4*(2*L)) + 16*r^2*L) :
    A^2+B^2-C^2/2 ≤ (8*r^3*L)^2 := by
  have hp : 0 < L := by linarith
  have hh := mul_le_mul_of_nonneg_right he (by positivity : 0 ≤ 4*r^4*L)
  have he₁ : C^2/(4*r^4*(2*L)) * (4*r^4*L) = C^2/2 := by field_simp
  rw [add_mul,add_mul,div_mul_cancel₀ _ (by positivity),div_mul_cancel₀ _ (by positivity),
    he₁] at hh
  linarith only [hh]

theorem track_half_length (hd : |A-C| ≤ B) (hV : 0 ≤ V)
    (he : A^2+B^2-C^2/2 ≤ V^2) :
    A ≤ C/2 + V := by
  have hh := pow_le_pow_left₀ (abs_nonneg _) hd 2
  rw [sq_abs] at hh
  by_contra! h
  have hs := pow_lt_pow_left₀ (by linarith only [h] : V < A - C/2) hV (by decide : 2 ≠ 0)
  linarith only [hh,he,hs,sq_nonneg V]

theorem track_midpoint_length (x y z : BraidSpace) (hV : 0 ≤ V)
    (he : dist x z ^ 2 + dist z y ^ 2 - dist x y ^ 2 / 2 ≤ V^2) :
    dist x z ≤ dist x y / 2 + V ∧ dist z y ≤ dist x y / 2 + V := by
  constructor
  · refine track_half_length ?_ hV he
    simpa only [dist_comm z x,dist_comm y x] using abs_dist_sub_le z y x
  refine track_half_length (B := dist x z) ?_ hV (by linarith only [he])
  simpa only [dist_comm z x] using abs_dist_sub_le z x y

end FPP3
