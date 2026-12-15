module

public import FPP3.Braids.WindowScales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing the critical powers with one-third and two-thirds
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

theorem cell_width_lower (h : CriticalRecords P F M L) (hs : 0 < s) (hs' : s ≤ 1) (j : ℕ) :
    s^((2:ℝ)/3) * recordWidth M j (L j) ≤ recordWidth M j (s*L j) := by
  have hl := critical_length_pos h j
  have hh : (s^((2:ℝ)/3))^2 = s * s^((1:ℝ)/3) := by
    rw [← rpow_mul_natCast hs.le,show (2:ℝ)/3*((2:ℕ):ℝ)=1+1/3 by norm_num,
      rpow_add hs,rpow_one]
  have hq := recordScale_pos h.1 j hl
  have he := rpow_le_rpow_of_exponent_ge hs hs' (criticalIndex_bounds j).2.le
  refine le_of_sq_le_sq ?_ (recordWidth_pos h.1 j (mul_pos hs hl)).le
  rw [mul_pow,hh,recordWidth_square h.1 j hl,recordWidth_square h.1 j (mul_pos hs hl),
    recordScale_rescale M j hs.le hl.le]
  linarith only [mul_le_mul_of_nonneg_right he (mul_pos (mul_pos hs hl) hq).le]

theorem cell_scale_upper (h : CriticalRecords P F M L) (hs : 0 < s) :
    ∀ᶠ j in atTop, ∀ r : ℝ, 0 < r → r ≤ 3*s*L j →
      recordScale M j r ≤ (2*3^((1:ℝ)/3))*s^((1:ℝ)/3)*recordScale M j (L j) := by
  have hv : 0 < 3*s := by positivity
  have he := tendsto_critical_power hv
  have hw : (3*s)^((1:ℝ)/3) < 2*(3*s)^((1:ℝ)/3) := by
    linarith only [rpow_pos_of_pos hv ((1:ℝ)/3)]
  filter_upwards [he.eventually (ge_mem_nhds hw)] with j hj
  intro r hr hr'
  have hl := critical_length_pos h j
  have hq := recordScale_pos h.1 j hl
  have hh : recordScale M j r ≤ recordScale M j (3*s*L j) :=
    mul_le_mul_of_nonneg_left (rpow_le_rpow hr.le hr' (criticalIndex_pos j).le)
      (recordAmplitude_pos h.1 j).le
  rw [recordScale_rescale M j hv.le hl.le] at hh
  rw [mul_assoc (2:ℝ) (3^((1:ℝ)/3)),← mul_rpow (by norm_num : (0:ℝ) ≤ 3) hs.le]
  exact hh.trans (mul_le_mul_of_nonneg_right hj hq.le)

end FPP3
