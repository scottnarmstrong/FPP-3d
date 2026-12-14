module

public import FPP3.Prism.SavingPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform coverage of the trip and gradient energy exceptions

The cell extent is the same integer used for the record. A
polynomial lower bound in B for the strip length suffices to
charge the global occupation exception.
-/

public section

open Real

namespace FPP3

variable {a b c s n r B L p D H I A β Q : ℝ}

theorem length_price_margin (ha : 0 < a) (hn : 1 ≤ n) (b : ℝ) :
    (b*n + 1) / a ≤ (b+1)/a * n := by
  rw [div_mul_eq_mul_div]
  exact div_le_div_of_nonneg_right (by linarith only [hn]) ha.le

theorem trip_grid_margin (ha : 0 < a) (hs : 0 < s) (hn : 1 ≤ n)
    (h : (2 + (b+1)/a)/s ≤ n) :
    1 + (b*n + 1)/a + 1 ≤ s * recordExtent n := by
  have hp := zero_lt_one.trans_le hn
  have hh := mul_le_mul_of_nonneg_right ((div_le_iff₀ hs).mp h) hp.le
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (Nat.le_ceil (n ^ 2)) hs.le)
  linarith only [length_price_margin ha hn b,hn,hh]

theorem occupation_prefactor (ha : 0 < a) (hb : 0 ≤ b) (hn : 1 ≤ n)
    (h : 4 + 3 * ((b+1)/a) ≤ n) :
    (⌈3 * (1 + (b*n + 1)/a)⌉₊ : ℝ) ^ 3 ≤ n ^ 6 := by
  have hp := zero_lt_one.trans_le hn
  have he : (⌈3 * (1 + (b*n + 1)/a)⌉₊ : ℝ) ≤ n ^ 2 := by
    refine (Nat.ceil_lt_add_one (by positivity : 0 ≤ 3 * (1 + (b*n + 1)/a))).le.trans ?_
    have hh := mul_le_mul_of_nonneg_right h hp.le
    linarith only [hn,hh,length_price_margin ha hn b]
  exact (pow_le_pow_left₀ (by positivity) he 3).trans_eq (by rw [← pow_mul])

theorem strip_occupation_decay (hn : 0 < n) (hB : 1 ≤ B) (hlog : log n ≤ B)
    (hβ : 0 < β) (h : 10 / (β * log 2) ≤ B) (hr : B ^ 1000 ≤ r) :
    (1 / 2 : ℝ) ^ ⌈β*r⌉₊ ≤ 1 / n ^ 10 := by
  have h₂ : 0 < log 2 := log_pos (by norm_num)
  have he := (div_le_iff₀ (mul_pos hβ h₂)).mp h
  have hb := zero_lt_one.trans_le hB
  have hr' := (pow_le_pow_right₀ hB (by decide : 2 ≤ 1000)).trans hr
  have hh := mul_le_mul_of_nonneg_right he hb.le
  have h₁ := mul_le_mul_of_nonneg_right hr' (mul_pos hβ h₂).le
  have h₃ := mul_le_mul_of_nonneg_right (Nat.le_ceil (β*r)) h₂.le
  rw [← log_le_log_iff (by positivity) (by positivity), log_pow, log_div (by norm_num)
    (by norm_num),log_one,log_div (by norm_num) (pow_pos hn _).ne',log_one,log_pow]
  push_cast
  linarith only [hlog,hh,h₁,h₃]

theorem strip_occupation_tail (ha : 0 < a) (hb : 0 ≤ b) (hn : 2 ≤ n)
    (hpref : 4 + 3 * ((b+1)/a) ≤ n) (hB : 1 ≤ B) (hlog : log n ≤ B)
    (hβ : 0 < β) (h : 10 / (β * log 2) ≤ B) (hr : B ^ 1000 ≤ r) :
    occupationTail a b β n r ≤ 1 / 2 := by
  have hn' : 1 ≤ n := by linarith
  have hp := zero_lt_one.trans_le hn'
  refine (mul_le_mul (occupation_prefactor ha hb hn' hpref)
    (strip_occupation_decay hp hB hlog hβ h hr) (by positivity) (pow_pos hp _).le).trans ?_
  rw [mul_one_div,div_le_div_iff₀ (by positivity) (by norm_num),one_mul,mul_comm]
  exact absorb_power hn' hn (by decide)

end FPP3
