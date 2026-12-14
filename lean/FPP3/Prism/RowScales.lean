module

public import FPP3.Prism.HorizontalCost
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Common numerical bounds on the rows
-/

public section

open Real

namespace FPP3

variable {n B r : ℝ}

theorem row_scale_bounds (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1+log (2+n) ≤ B)
    (hBn : B^11000 ≤ n) :
    100 ≤ n ∧ 20 ≤ scaleCount n ∧ log n ≤ B ∧ 1 ≤ log B ∧ 1 ≤ B ∧ B ≤ n ∧
      B^800 ≤ n ∧ 0 < tripMesh n ∧ tripMesh n ≤ 1 ∧ 1 / B^100 ≤ tripMesh n ∧
      0 < 1 / n ^ 100 ∧ 1 / n ^ 100 ≤ 1 := by
  have hB := log_le_record_scale hn hlog
  have hl : 1 ≤ log n := by linarith
  have hp := zero_lt_one.trans_le hl
  obtain ⟨hb,hbn,h₀,h₁⟩ := lower_scale_length hl hB
    ((pow_le_pow_right₀ (hl.trans hB) (by decide : 1100 ≤ 11000)).trans hBn)
  have he : 1 ≤ log B := by
    have hh := log_le_log (by norm_num : (0 : ℝ) < 2 ^ 2)
      (show (2 : ℝ) ^ 2 ≤ B by linarith)
    rw [log_pow] at hh
    push_cast at hh
    linarith [log_two_gt_d9]
  have hk : 20 ≤ scaleCount n := by
    exact_mod_cast (show (20 : ℝ) ≤ scaleCount n from
      (show 20 ≤ log n by linarith).trans (scaleCount_comparison hn hL).1)
  exact ⟨by linarith,hk,hB,he,hb,hbn,h₀,one_div_pos.mpr (pow_pos hp _),
    one_div_le_one_div_of_le one_pos (one_le_pow₀ hl) |>.trans_eq (one_div_one),
    reciprocal_power_mono hl hB (le_refl _),by positivity,
    (one_div_le_one_div_of_le one_pos (one_le_pow₀ h₁)).trans_eq one_div_one⟩

theorem row_radius_bounds (hn : 100 ≤ n) (hB : 2048 ≤ B)
    (hr : B^1000 ≤ r) (hr' : r^2 ≤ n) :
    B^5+2 < r ∧ r ≤ n/2 := by
  have hb : 1 ≤ B := by linarith
  have hh : B^5 + 2 < B^6 := by
    have hu := mul_le_mul_of_nonneg_right hB (pow_pos (zero_lt_one.trans_le hb) 5).le
    rw [← pow_succ',show 5+1 = (6 : ℕ) by decide] at hu
    linarith only [hu,one_le_pow₀ (n := 5) hb]
  exact ⟨hh.trans_le ((pow_le_pow_right₀ hb (by decide : 6 ≤ 1000)).trans hr),
    by nlinarith only [hn,hr',sq_nonneg (r-1)]⟩

end FPP3
