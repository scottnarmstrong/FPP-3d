module

public import FPP3.Prism.SteinKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform Taylor bounds on the centered Stein kernel
-/

public section

open Real Filter Set
open scoped Topology

namespace FPP3

variable {u t v a b x y : ℝ}


theorem steinWeight_pos (u t v : ℝ) : 0 < steinWeight u t v := exp_pos _

theorem steinWeight_le (ht : t ∈ Icc 0 u) (hv : 0 ≤ v) : steinWeight u t v ≤ 1 := by
  refine exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg
    (mul_nonpos_of_nonpos_of_nonneg ?_ hv) (by norm_num))
  exact sub_nonpos.mpr (pow_le_pow_left₀ ht.1 ht.2 _)

theorem steinWeight_gap (ht : t ∈ Icc 0 u) (hv : 0 ≤ v) :
    |steinWeight u t v - 1| ≤ u^2*v/2 := by
  rw [abs_of_nonpos (sub_nonpos.mpr (steinWeight_le ht hv))]
  unfold steinWeight
  linarith only [add_one_le_exp ((t^2-u^2)*v/2),mul_nonneg (sq_nonneg t) hv]

theorem steinKernel_coarse (ht : t ∈ Icc 0 u) (hv : 0 ≤ v) (x : ℝ) : |steinKernel u t v x| ≤ 2 := by
  have hh : (0:ℝ) ∈ Icc 0 u := ⟨le_rfl,ht.1.trans ht.2⟩
  refine (abs_sub _ _).trans ?_
  rw [abs_mul,abs_of_pos (steinWeight_pos _ _ _),abs_of_pos (steinWeight_pos _ _ _)]
  linarith only [steinWeight_le hh hv,(mul_le_of_le_one_left (abs_nonneg _) (steinWeight_le ht hv)).trans
    (abs_cos_le_one (t*x))]

theorem steinKernel_bound (ht : t ∈ Icc 0 u) (hv : 0 ≤ v) (x : ℝ) :
    |steinKernel u t v x| ≤ u^2 * (v+x^2) := by
  have hh : (0:ℝ) ∈ Icc 0 u := ⟨le_rfl,ht.1.trans ht.2⟩
  have he : steinKernel u t v x =
      steinWeight u t v * (cos (t*x)-1) + ((steinWeight u t v-1) - (steinWeight u 0 v-1)) := by
    unfold steinKernel
    ring
  have hs : |steinWeight u t v * (cos (t*x)-1)| ≤ u^2*x^2/2 := by
    rw [abs_mul,abs_of_pos (steinWeight_pos _ _ _)]
    refine (mul_le_of_le_one_left (abs_nonneg _) (steinWeight_le ht hv)).trans ?_
    rw [abs_of_nonpos (sub_nonpos.mpr (cos_le_one _)),neg_sub]
    refine (one_sub_cos_le_half_sq _).trans ?_
    rw [mul_pow]
    exact div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ht.1 ht.2 _) (sq_nonneg _)) (by norm_num)
  rw [he]
  refine (abs_add_le _ _).trans ((add_le_add hs ((abs_sub _ _).trans
    (add_le_add (steinWeight_gap ht hv) (steinWeight_gap hh hv)))).trans ?_)
  linarith only [mul_nonneg (sq_nonneg u) (sq_nonneg x)]

theorem steinX_coarse (ht : t ∈ Icc 0 u) (hv : 0 ≤ v) (x : ℝ) : |steinX u t v x| ≤ u := by
  rw [steinX,abs_mul,abs_mul,abs_neg,abs_of_pos (steinWeight_pos _ _ _),abs_of_nonneg ht.1]
  exact (mul_le_of_le_one_right (mul_nonneg (steinWeight_pos _ _ _).le ht.1)
    (abs_sin_le_one _)).trans ((mul_le_of_le_one_left ht.1 (steinWeight_le ht hv)).trans ht.2)

theorem steinX_bound (ht : t ∈ Icc 0 u) (hv : 0 ≤ v) (x : ℝ) :
    |steinX u t v x| ≤ u^2 * |x| := by
  rw [steinX,abs_mul,abs_mul,abs_neg,abs_of_pos (steinWeight_pos _ _ _),abs_of_nonneg ht.1]
  refine (mul_le_mul (mul_le_of_le_one_left ht.1 (steinWeight_le ht hv))
    abs_sin_le_abs (abs_nonneg _) ht.1).trans ?_
  rw [abs_mul,abs_of_nonneg ht.1,← mul_assoc,← sq]
  exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ht.1 ht.2 _) (abs_nonneg _)

theorem steinV_bound (ht : t ∈ Icc 0 u) (hv : 0 ≤ v) (x : ℝ) : |steinV u t v x| ≤ u^2 := by
  have hh : (0:ℝ) ∈ Icc 0 u := ⟨le_rfl,ht.1.trans ht.2⟩
  rw [steinV,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 2)]
  refine (div_le_iff₀ (by norm_num : (0:ℝ) < 2)).mpr ((abs_add_le _ _).trans ?_)
  simp only [abs_mul,abs_of_pos (steinWeight_pos _ _ _),abs_of_nonneg (sq_nonneg u)]
  rw [abs_of_nonpos (sub_nonpos.mpr (pow_le_pow_left₀ ht.1 ht.2 2)),neg_sub,mul_assoc]
  have ha := mul_le_of_le_one_right (sub_nonneg.mpr (pow_le_pow_left₀ ht.1 ht.2 2))
    ((mul_le_of_le_one_left (abs_nonneg _) (steinWeight_le ht hv)).trans (abs_cos_le_one (t*x)))
  linarith only [ha,sq_nonneg t,mul_le_of_le_one_right (sq_nonneg u) (steinWeight_le hh hv)]

end FPP3
