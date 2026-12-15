module

public import FPP3.Braids.AxisFrame
public import FPP3.Braids.CriticalWidth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform conversion from physical to scaled transverse windows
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

theorem window_length (h : CriticalRecords P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (j : ℕ) :
    0 < (u-t)*L j ∧ (u-t)*L j ∈ Icc (c*L j) (d*L j) := by
  have hl := critical_length_pos h j
  exact ⟨mul_pos (hc.trans_le hs.1) hl,mul_le_mul_of_nonneg_right hs.1 hl.le,
    mul_le_mul_of_nonneg_right hs.2 hl.le⟩

theorem window_scale (h : CriticalRecords P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (j : ℕ) :
    recordScale M j ((u-t)*L j) ≤ max 1 d * recordScale M j (L j) := by
  have hv := window_length h hc hs j
  have hl := critical_length_pos h j
  exact recordScale_dilate h.1 j hv.1 hl (le_max_left _ _)
    (hv.2.2.trans (mul_le_mul_of_nonneg_right (le_max_right _ _) hl.le))

theorem window_width (h : CriticalRecords P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (j : ℕ) :
    recordWidth M j (L j) ≤ max 1 (1/c) * recordWidth M j ((u-t)*L j) := by
  have hv := window_length h hc hs j
  have hl := critical_length_pos h j
  refine recordWidth_dilate h.1 j hl hv.1 (le_max_left _ _) ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right _ _) hv.1.le)
  rw [one_div,inv_mul_eq_div,le_div_iff₀ hc,mul_comm (L j)]
  exact hv.2.1

theorem window_radius (h : CriticalRecords P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (j : ℕ) (hB : 0 < B)
    {p v : Pt 2} (hv : v ∈ fiberBox p (B*recordWidth M j (L j))) :
    dist v p ≤ (√2 * B * max 1 (1/c)) * recordWidth M j ((u-t)*L j) := by
  have hw := recordWidth_pos h.1 j (critical_length_pos h j)
  have he := fiberBox_radius (mul_pos hB hw).le hv
  norm_num only [Nat.cast_ofNat] at he
  rw [← mul_assoc] at he
  rw [mul_assoc (√2*B)]
  exact he.trans (mul_le_mul_of_nonneg_left (window_width h hc hs j) (by positivity))

end FPP3
