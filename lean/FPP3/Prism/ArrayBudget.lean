module

public import FPP3.Prism.ArrayDepth
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Number of rows and sum of their normalized widths
-/

public section

open Real

namespace FPP3

variable {n B η : ℝ} {j k : ℕ}

theorem terminal_cutoff (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hl : 1 ≤ log B) (hη : 0 < η) (hη' : η ≤ 1) (h : η^4 = log B / (scaleCount n : ℝ)) :
    1 ≤ η * B^1100 := by
  obtain ⟨hl',hu⟩ := scaleCount_comparison hn hL
  have hp : 0 < (scaleCount n : ℝ) := by linarith
  have hh : (scaleCount n : ℝ) ≤ B^1100 := by
    refine hu.trans ?_
    have hb : 1 ≤ B := by linarith
    have hu' := mul_le_mul_of_nonneg_right (show 2 ≤ B by linarith)
      (zero_le_one.trans hb)
    exact (show 2*log n ≤ B^2 by linarith).trans (pow_le_pow_right₀ hb (by decide))
  have hk : η^4 ≤ η := pow_le_of_le_one hη.le hη' (by decide)
  rw [h] at hk
  exact hl.trans (((div_le_iff₀ hp).mp hk).trans (mul_le_mul_of_nonneg_left hh hη.le))

theorem lastRow_power (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hη : 1 ≤ η * B^1100) (hη' : η ≤ 1) :
    (2 : ℝ) ^ lastRow n B η ≤ B ^ 2211 := by
  have hl : 0 < log n := by linarith
  have hb := hl.trans_le hB
  have hh := (firstDepthIndex_log hn hL).2.trans (pow_le_pow_left₀ hl.le hB 11)
  have he := (scaleCount_dyadic (one_le_pow₀ (n := 2) hη)).1
  have hu := he.trans (pow_le_pow_left₀ (zero_le_one.trans hη)
    (mul_le_of_le_one_left (pow_pos hb _).le hη') 2)
  rw [lastRow,pow_add]
  exact (mul_le_mul hh hu (by positivity) (by positivity)).trans_eq (by
    rw [← pow_mul,← pow_add])

theorem lastRow_bound (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hη : 1 ≤ η * B^1100) (hη' : η ≤ 1) :
    (lastRow n B η : ℝ) ≤ 4422 * log B := by
  have hh := log_le_log (by positivity) (lastRow_power hn hL hB hη hη')
  rw [log_pow,log_pow] at hh
  push_cast at hh
  have hl := mul_le_mul_of_nonneg_left (show 1 / 2 ≤ log 2 by linarith [log_two_gt_d9])
    (Nat.cast_nonneg (α := ℝ) (lastRow n B η))
  linarith only [hh,hl]

theorem rowSize_sum (n : ℝ) (j : ℕ) :
    (∑ i ∈ Finset.range j, rowSize n i) ≤ 3 * rowSize n j := by
  have hs : 4/3 ≤ √2 := by rw [le_sqrt (by norm_num) (by norm_num)]; norm_num
  induction j with
  | zero => rw [Finset.sum_range_zero]; exact mul_nonneg (by norm_num) (rowSize_pos _ _).le
  | succ j ih =>
    rw [Finset.sum_range_succ,rowSize_succ]
    linarith only [ih,mul_le_mul_of_nonneg_right hs (rowSize_pos n j).le]

theorem rowSize_sum_bound (hB : 1 ≤ B) (hη : 1 ≤ η * B^1100) :
    (∑ j ∈ Finset.range (lastRow n B η), rowSize n j / B^1100) ≤ 3 * η := by
  have hb := zero_lt_one.trans_le hB
  rw [← Finset.sum_div]
  refine (div_le_div_of_nonneg_right (rowSize_sum _ _) (pow_pos hb _).le).trans ?_
  rw [mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (lastRow_ratio hB hη).2 (by norm_num)

end FPP3
