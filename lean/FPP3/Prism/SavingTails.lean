module

public import FPP3.Prism.SavingPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian tails at the logarithmic cutoff

A grid of extent equal to the record extent has at most the ninth
power of the trip length many cells. The resulting union bound
absorbs the reciprocal of the floor in the logarithmic prediction.
-/

public section

open Real

namespace FPP3

variable {a b c s n r B L p D H I A β Q : ℝ}

theorem log_gaussian_tail (hn : 0 < n) (hL : 500 ≤ log n) :
    exp (-(log n ^ 2) / 2) ≤ 1 / n ^ 220 := by
  rw [← log_le_log_iff (exp_pos _) (by positivity), log_exp, log_div (by norm_num)
    (pow_pos hn _).ne', log_one, log_pow]
  push_cast
  nlinarith only [hL]

theorem trip_grid_card (hn : 5 ≤ n) :
    (Fintype.card (BoxGrid (recordExtent n)) : ℝ) ≤ n ^ 9 := by
  have he : Fintype.card (BoxGrid (recordExtent n)) = Fintype.card (TripRecord n) := by
    unfold BoxGrid TripRecord CrossingRecord
    rw [Fintype.card_prod,Fintype.card_prod,mul_comm]
  rw [he]
  exact tripRecord_card hn

theorem log_redraw_tail (hn : 6 ≤ n) (hL : 500 ≤ log n) :
    redrawTail (recordExtent n) (log n) ≤ 1 / n ^ 200 := by
  have hn' : 1 ≤ n := by linarith
  have hp := zero_lt_one.trans_le hn'
  have hu := (mul_le_mul_of_nonneg_left (trip_grid_card (by linarith only [hn] : 5 ≤ n))
    (by norm_num : (0 : ℝ) ≤ 6)).trans (absorb_power hn' hn (by decide : 9 < 10))
  refine (mul_le_mul hu (log_gaussian_tail hp hL) (exp_pos _).le (pow_pos hp _).le).trans ?_
  rw [mul_one_div,div_le_div_iff₀ (by positivity) (by positivity),one_mul,← pow_add]
  exact pow_le_pow_right₀ hn' (by decide)

theorem log_alignment_tail (hn : 6 ≤ n) (hL : 500 ≤ log n) (hB : log n ≤ B) :
    2 * exp (-(B ^ 2)) ≤ 1 / n ^ 200 := by
  have hn' : 1 ≤ n := by linarith
  have hp := zero_lt_one.trans_le hn'
  have hu : exp (-(B^2)) ≤ exp (-(log n ^ 2) / 2) := by
    rw [exp_le_exp]
    nlinarith only [hL,hB]
  refine (mul_le_mul_of_nonneg_left (hu.trans (log_gaussian_tail hp hL))
    (by norm_num : (0 : ℝ) ≤ 2)).trans ?_
  rw [mul_one_div]
  exact absorb_div_power hn' (by linarith only [hn]) (by decide)

theorem floor_le_budget (hB : 1 ≤ B) (hn : B ^ 1100 ≤ n) {k : ℕ} (hk : k ≠ 0) :
    1 / n ^ k ≤ 1 / B ^ 1100 := by
  have hn' := (one_le_pow₀ hB).trans hn
  exact one_div_le_one_div_of_le (pow_pos (zero_lt_one.trans_le hB) _)
    (hn.trans (le_self_pow₀ hn' hk))

end FPP3
