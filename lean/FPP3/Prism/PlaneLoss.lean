module

public import FPP3.Prism.RowAverage
public import FPP3.Prism.SavingPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform loss at the endpoints of the plane interval
-/

public section

open Real

namespace FPP3

variable {n B r S : ℝ}

theorem budget_price_range (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B) :
    priceRange (B^1100) (1/n^100) ≤ B^1102 := by
  have hb : 0 < B := by linarith
  have he : priceRange (B^1100) (1/n^100) = B^1100 * (100 * log n + log 4) := by
    rw [priceRange,log_div (by norm_num) (pow_pos hn _).ne',log_one,log_pow]
    push_cast
    ring
  have hh : 100 * log n + log 4 ≤ B^2 := by
    have hu := log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 4)
    nlinarith only [hu,hB,hL,mul_le_mul_of_nonneg_right (hL.trans hB) hb.le]
  rw [he,show 1102 = 1100 + 2 by decide,pow_add]
  exact mul_le_mul_of_nonneg_left hh (pow_pos hb _).le

theorem normalized_price_range (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hS : 1/log n ^ 6 ≤ S) :
    priceRange (B^1100) (1/n^100) / S ≤ B^1108 := by
  have hl : 0 < log n := by linarith
  have hb := hl.trans_le hB
  have hs : 1/B^6 ≤ S := (one_div_le_one_div_of_le (pow_pos hl _)
    (pow_le_pow_left₀ hl.le hB 6)).trans hS
  have hp := (one_div_pos.mpr (pow_pos hb 6)).trans_le hs
  rw [div_le_iff₀ hp]
  refine (budget_price_range hn hL hB).trans ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hs (pow_pos hb _).le)
  rw [show 1108 = 1102 + 6 by decide,pow_add,mul_assoc,mul_one_div,div_self (pow_pos hb _).ne',mul_one]

theorem plane_loss (hn : 100 ≤ n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hBn : B ^ 11000 ≤ n) (hr : 0 ≤ r) (hr' : r^2 ≤ n) {C : ℝ} (hC : C ≤ B^1110) :
    r * C / (planeIndices n).card ≤ 1 / log n ^ 100 := by
  have hl : 1 ≤ log n := by linarith
  have hb := hl.trans hB
  have hp := zero_lt_one.trans_le hb
  have hn' := Nat.cast_pos (α := ℝ) |>.mpr (planeIndices_nonempty hn).card_pos
  have hs : B^5500 ≤ √n := by
    refine le_trans (le_of_eq ?_) (sqrt_le_sqrt hBn)
    rw [show 11000 = 5500 * 2 by decide,pow_mul,sqrt_sq (pow_pos hp _).le]
  have he : r ≤ √n := (sqrt_sq hr).symm.trans_le (sqrt_le_sqrt hr')
  refine le_trans ?_ (reciprocal_power_mono hl hB (show 100 ≤ 100 by decide))
  rw [div_le_div_iff₀ hn' (by positivity),one_mul]
  have hh : 8 * B ^ (1110+100) ≤ √n := (absorb_power hb (by linarith) (by decide)).trans hs
  apply le_of_mul_le_mul_left _ (by norm_num : (0 : ℝ) < 8)
  refine le_trans ?_ (planeIndices_lower hn)
  refine le_trans (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hC hr) (pow_pos hp _).le)
    (by norm_num : (0 : ℝ) ≤ 8)) ?_
  rw [mul_assoc r,← pow_add,mul_left_comm]
  exact (mul_le_mul he hh (by positivity) (sqrt_nonneg _)).trans_eq (mul_self_sqrt (by linarith))

end FPP3
