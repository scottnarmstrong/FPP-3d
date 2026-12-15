module

public import FPP3.Braids.BraidPoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exact formula for the error in the kinetic approximation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}

theorem distanceExcess_nonneg (hQ : 0 < Q) (L W t u : ℝ) (x y : BraidSpace) :
    0 ≤ distanceExcess L Q W t u x y :=
  div_nonneg (sub_nonneg.mpr (braidPoint_dist_lower L W t u x y)) hQ.le

theorem kinetic_gap_of_sq {R d : ℝ} (hL : 0 < L) (hQ : 0 < Q) (hs : 0 < s)
    (h : R^2 = (s*L)^2 + (L*Q)*d^2) :
    d^2/(2*s) - (R-s*L)/Q = Q/L * ((R-s*L)/Q)^2 / (2*s) := by
  field_simp
  linarith only [h]

theorem kinetic_gap (hL : 0 < L) (hQ : 0 < Q) (hW : W^2 = L*Q)
    (htu : t < u) (x y : BraidSpace) :
    kinetic (u-t) x y - distanceExcess L Q W t u x y =
      Q/L * (distanceExcess L Q W t u x y)^2 / (2*(u-t)) := by
  have hh := braidPoint_dist_sq L W t u x y
  rw [hW] at hh
  exact kinetic_gap_of_sq hL hQ (sub_pos.mpr htu) hh

theorem distanceExcess_le_kinetic (hL : 0 < L) (hQ : 0 < Q) (hW : W^2 = L*Q)
    (htu : t < u) (x y : BraidSpace) :
    distanceExcess L Q W t u x y ≤ kinetic (u-t) x y := by
  apply sub_nonneg.mp
  rw [kinetic_gap hL hQ hW htu]
  exact div_nonneg (mul_nonneg (div_nonneg hQ.le hL.le) (sq_nonneg _))
    (mul_nonneg (by norm_num) (sub_nonneg.mpr htu.le))

theorem distanceExcess_close (hL : 0 < L) (hQ : 0 < Q) (hW : W^2 = L*Q)
    (htu : t < u) (x y : BraidSpace) :
    |distanceExcess L Q W t u x y - kinetic (u-t) x y| ≤
      Q/L * (kinetic (u-t) x y)^2 / (2*(u-t)) := by
  have hh := distanceExcess_le_kinetic hL hQ hW htu x y
  rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr hh),kinetic_gap hL hQ hW htu]
  exact div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (distanceExcess_nonneg hQ _ _ _ _ _ _) hh 2)
      (div_nonneg hQ.le hL.le)) (mul_nonneg (by norm_num) (sub_nonneg.mpr htu.le))

end FPP3
