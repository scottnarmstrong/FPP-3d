module

public import FPP3.Braids.EuclideanExcess
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The uniform kinetic approximation on bounded spatial windows
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}

theorem kinetic_nonneg (hs : 0 < s) (x y : BraidSpace) : 0 ≤ kinetic s x y :=
  div_nonneg (sq_nonneg _) (by positivity)

theorem kinetic_window (hδ : 0 < δ) (hs : δ ≤ s) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) :
    kinetic s x y ≤ 2*B^2/δ := by
  have hh : dist x y ≤ 2*B := by
    rw [dist_eq_norm,two_mul]
    exact (norm_sub_le _ _).trans (add_le_add hx hy)
  calc
    kinetic s x y ≤ (2*B)^2/(2*δ) :=
      div_le_div₀ (sq_nonneg _) (pow_le_pow_left₀ dist_nonneg hh 2)
        (by positivity) (by linarith only [hs])
    _ = _ := by ring

theorem distanceExcess_window (hL : 0 < L) (hQ : 0 < Q) (hW : W^2 = L*Q)
    (hδ : 0 < δ) (hs : δ ≤ u-t) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) :
    |distanceExcess L Q W t u x y - kinetic (u-t) x y| ≤ Q/L * ((2*B^2/δ)^2/(2*δ)) := by
  have htu := hδ.trans_le hs
  refine (distanceExcess_close hL hQ hW (sub_pos.mp htu) x y).trans ?_
  rw [mul_div_assoc]
  exact mul_le_mul_of_nonneg_left
    (div_le_div₀ (sq_nonneg _) (pow_le_pow_left₀ (kinetic_nonneg htu x y) (kinetic_window hδ hs hx hy) 2)
      (by positivity) (by linarith only [hs]))
    (div_nonneg hQ.le hL.le)

end FPP3
