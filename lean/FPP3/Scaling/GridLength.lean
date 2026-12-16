module

public import FPP3.Scaling.GridLinks
public import FPP3.Braids.EuclideanExcess
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Geometry of a link between adjacent grids
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {R k l : ℕ} {S : TimePoint → TimePoint → ℝ} {D γ : ℝ} {p q : TimePoint}

variable {L Q W A ρ : ℝ}

theorem gridJump_length (hj : GridJump k p q) (hl : 0 < L) (hw : 0 ≤ W) (hW : W ≤ L) :
    dist (braidPoint L W p.1 p.2) (braidPoint L W q.1 q.2) ≤ 8*timeMesh k*L := by
  have hp := timeMesh_pos k
  have hu := sub_nonneg.mp (hp.le.trans hj.1.1)
  have he := braidPoint_dist_upper hl.le hw hu p.2 q.2
  have ht := mul_le_mul_of_nonneg_right hj.1.2 hl.le
  have hx := mul_le_mul hW hj.2 dist_nonneg hl.le
  linarith only [he,ht,hx]

theorem gridJump_excess (hj : GridJump k p q) (hl : 0 < L) (hq : 0 < Q) (hW : W^2 = L*Q) :
    distanceExcess L Q W p.1 q.1 p.2 q.2 ≤ 5*timeMesh k := by
  have hp := timeMesh_pos k
  have ht := hp.trans_le hj.1.1
  refine (distanceExcess_le_kinetic hl hq hW (sub_pos.mp ht) _ _).trans ?_
  unfold kinetic
  rw [div_le_iff₀ (by positivity)]
  have he := pow_le_pow_left₀ dist_nonneg hj.2 2
  have hh := mul_le_mul_of_nonneg_left hj.1.1 hp.le
  linarith only [he,hh,sq_nonneg (timeMesh k)]

theorem gridJump_scale {s : ℝ} (hs : 0 ≤ s) (h : s ≤ 8*timeMesh k*L)
    (hl : 0 < L) (hA : 0 < A) (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    A * s^ρ ≤ 8 * timeMesh k ^ ρ * (A * L^ρ) := by
  have hp := timeMesh_pos k
  have he := Real.rpow_le_rpow hs h hρ.le
  have ht : (8:ℝ)^ρ ≤ 8 := (Real.rpow_le_rpow_of_exponent_le (by norm_num) hr).trans_eq
    (Real.rpow_one _)
  rw [Real.mul_rpow (by positivity) hl.le, Real.mul_rpow (by norm_num) hp.le] at he
  refine (mul_le_mul_of_nonneg_left he hA.le).trans ?_
  refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right ht (Real.rpow_pos_of_pos hp ρ).le)
    (Real.rpow_pos_of_pos hl ρ).le) hA.le).trans_eq ?_
  ring

theorem gridJump_split (ρ : ℝ) (k : ℕ) :
    (timeMesh k)^ρ / ((timeMesh k)^2)^(ρ/4) = (timeMesh k)^(ρ/2) := by
  have hp := timeMesh_pos k
  rw [← Real.rpow_natCast (timeMesh k) 2, ← Real.rpow_mul hp.le,
    ← Real.rpow_sub hp]
  congr 1
  push_cast
  ring

end FPP3
