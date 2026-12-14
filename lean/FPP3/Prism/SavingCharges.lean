module

public import FPP3.Prism.SavingTails
public import FPP3.Prism.SavingCut
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mean comparison error at the first row

The Gaussian draw and alignment tails absorb both the floor and
the full deterministic range of the predictions. The numerical
estimate remains uniform in a choice of plane.
-/

public section

open Real

namespace FPP3

variable {a b c s n r B L p D H I A β Q : ℝ}

theorem floor_price_range (hn : 500 ≤ n) (hQ : 0 < Q) (hQ' : Q ≤ n) :
    priceRange Q (1/n ^ 100) ≤ n ^ 3 := by
  have hp : 0 < n := by linarith
  have hh : 100 * log n + log 4 ≤ n ^ 2 := by
    nlinarith only [hn,log_le_sub_one_of_pos hp,log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 4)]
  have he : priceRange Q (1/n ^ 100) = Q * (100 * log n + log 4) := by
    rw [priceRange,log_div (by norm_num) (pow_pos hp _).ne',log_one,log_pow]
    push_cast
    ring
  rw [he]
  exact ((mul_le_mul_of_nonneg_left hh hQ.le).trans
    (mul_le_mul_of_nonneg_right hQ' (sq_nonneg _))).trans_eq (by ring)

theorem redraw_floor_bound (hn : 500 ≤ n) (hQ : 0 < Q) (hQ' : Q ≤ n)
    {d : ℝ} (hd : d ≤ 1/n ^ 200) : Q * (4 * d / (1/n ^ 100)) ≤ 1/n := by
  have hn' : 1 ≤ n := by linarith
  have hp := zero_lt_one.trans_le hn'
  refine (mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hd
      (by norm_num : (0 : ℝ) ≤ 4)) (by positivity)) hQ.le).trans ?_
  refine (mul_le_mul_of_nonneg_right hQ' (by positivity)).trans ?_
  field_simp
  exact (show 4 ≤ n by linarith).trans (le_self_pow₀ hn' (by decide))

theorem alignment_price_bound (hn : 500 ≤ n) (hQ : 0 < Q) (hQ' : Q ≤ n)
    {d : ℝ} (hd : 0 ≤ d) (hd' : d ≤ 1/n ^ 200) :
    d * priceRange Q (1/n ^ 100) ≤ 1/n := by
  have hn' : 1 ≤ n := by linarith
  have hp := zero_lt_one.trans_le hn'
  refine (mul_le_mul_of_nonneg_left (floor_price_range hn hQ hQ') hd).trans ?_
  refine (mul_le_mul_of_nonneg_right hd' (by positivity)).trans ?_
  rw [div_mul_eq_mul_div,one_mul,div_le_div_iff₀ (by positivity) hp,one_mul,← pow_succ]
  exact pow_le_pow_right₀ hn' (by decide)

theorem log_trip_charge (hn : 500 ≤ n) (hL : 500 ≤ log n) (hB : log n ≤ B)
    (hQ : B ^ 1100 ≤ n) {v : ℝ} (hv : v ≤ 2 / log n ^ 90) :
    tripCharge (recordExtent n) (log n) B (B ^ 1100) (1/n ^ 100) v ≤ 4 / log n ^ 90 := by
  have hL' : 1 ≤ log n := by linarith
  have hb := zero_lt_one.trans_le (hL'.trans hB)
  have hq := pow_pos hb 1100
  have hh := redraw_floor_bound hn hq hQ (log_redraw_tail (by linarith) hL)
  have hk := alignment_price_bound hn hq hQ (by positivity) (log_alignment_tail (by linarith) hL hB)
  have he := (one_div_le_one_div_of_le hq hQ).trans
    (reciprocal_power_mono hL' hB (show 90 ≤ 1100 by decide))
  unfold tripCharge
  refine (add_le_add (add_le_add hv (hh.trans he)) (hk.trans he)).trans_eq ?_
  rw [← add_div,← add_div]
  norm_num

theorem log_saving_budget {a b e t : ℝ} (hL : 100 ≤ L) (hB : L ≤ B)
    (hprob : 1 / savingProbability ≤ L)
    (ha : a ≤ 1 / B ^ 1100) (hb : b ≤ 1 / B ^ 1100)
    (he : e ≤ 4 / L ^ 90) (ht : 1 / L ^ 6 ≤ t) :
    savingBudget a b e t B ≤ savingProbability := by
  have hl : 1 ≤ L := by linarith
  have hp := zero_lt_one.trans_le hl
  have ht' := (show 0 < 1 / L ^ 6 by positivity).trans_le ht
  have hm := reciprocal_power_mono hl hB (show 40 ≤ 1100 by decide)
  have hv : e / (t/8) ≤ 32 / L ^ 40 := by
    refine (div_le_div_of_nonneg_right he (by positivity)).trans ?_
    refine (div_le_div_of_nonneg_left (by positivity) (by positivity)
      (div_le_div_of_nonneg_right ht (by norm_num))).trans ?_
    field_simp
    linarith only [one_le_pow₀ (n := 44) hl]
  have hh : 64 / B ^ 40 ≤ 64 / L ^ 40 :=
    div_le_div_of_nonneg_left (by norm_num) (by positivity) (pow_le_pow_left₀ hp.le hB _)
  have hx : 1 / L ≤ savingProbability := by
    rw [div_le_iff₀ hp,mul_comm]
    exact (div_le_iff₀ savingProbability_pos).mp hprob
  unfold savingBudget
  refine (add_le_add (add_le_add (add_le_add (ha.trans hm) (hb.trans hm)) hv) hh).trans ?_
  rw [← add_div,← add_div,← add_div]
  refine le_trans ?_ hx
  simpa only [pow_one] using
    absorb_div_power hl (show (1:ℝ)+1+32+64 ≤ L by linarith only [hL]) (show 1 < 40 by decide)

end FPP3
