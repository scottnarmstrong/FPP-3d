module

public import FPP3.Braids.WindowScales
public import FPP3.Braids.CriticalEuclidean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Scaling the squared radius and its exponential budget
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C V : ℝ}

theorem window_tube_radius (h : CriticalRecords P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (hV : 0 ≤ V)
    (hz : ‖Pt.tr ((axisFrame (L j) t).symm (recordPoint L M j s z))‖ ^ 2 ≤ ((u-t)*L j) * V) :
    ‖z‖^2 ≤ d / recordScale M j (L j) * V := by
  have hl := critical_length_pos h j
  have hw := recordWidth_pos h.1 j hl
  have hq := recordScale_pos h.1 j hl
  rw [recordPoint,axisFrame_radius hw.le,mul_pow,recordWidth_square h.1 j hl] at hz
  rw [div_mul_eq_mul_div,le_div_iff₀ hq]
  exact le_of_mul_le_mul_left
    (by linarith only [hz,mul_le_mul_of_nonneg_right (window_length h hc hs j).2.2 hV]) hl

theorem window_tube_budget (h : CriticalRecords P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (hC : 0 < C)
    {U : Ω → ℝ} (hU : IsOs P 1 (C*recordScale M j ((u-t)*L j)) U) :
    IsOs P 1 (d * (C * max 1 d)) (fun ω => d / recordScale M j (L j) * U ω) := by
  have hl := critical_length_pos h j
  have hq := recordScale_pos h.1 j hl
  have hq' := recordScale_pos h.1 j (window_length h hc hs j).1
  have hd := (hc.trans_le hs.1).trans_le hs.2
  have hV := (isOs_mul_iff (div_pos hd hq)).mpr hU
  refine hV.mono_scale zero_le_one (by positivity) ?_
  rw [div_mul_eq_mul_div,div_le_iff₀ hq]
  linarith only [mul_le_mul_of_nonneg_left (window_scale h hc hs j) (mul_pos hd hC).le]

end FPP3
