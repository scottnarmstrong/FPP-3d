module

public import FPP3.Prism.TripSaving
public import FPP3.Prism.TripScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Elementary scale bounds for the first row

The letter L in these estimates denotes the Gaussian coordinate
cutoff, eventually chosen to be the natural logarithm of the trip
length. B is the larger record budget.
-/

public section

open Real

namespace FPP3

variable {a b c s n r B L p D H I A β Q : ℝ}

theorem absorb_power {x y : ℝ} {m n : ℕ} (hx : 1 ≤ x) (hy : y ≤ x) (h : m < n) :
    y * x ^ m ≤ x ^ n := by
  refine (mul_le_mul_of_nonneg_right hy (pow_pos (zero_lt_one.trans_le hx) _).le).trans ?_
  rw [← pow_succ']
  exact pow_le_pow_right₀ hx h

theorem absorb_div_power {x y : ℝ} {m n : ℕ} (hx : 1 ≤ x) (hy : y ≤ x) (h : m < n) :
    y / x ^ n ≤ 1 / x ^ m := by
  have hp := zero_lt_one.trans_le hx
  rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  exact absorb_power hx hy h

theorem reciprocal_power_mono {x y : ℝ} {m n : ℕ} (hx : 1 ≤ x) (hy : x ≤ y) (h : m ≤ n) :
    1 / y ^ n ≤ 1 / x ^ m :=
  one_div_le_one_div_of_le (pow_pos (zero_lt_one.trans_le hx) _)
    ((pow_le_pow_left₀ (zero_le_one.trans hx) hy _).trans (pow_le_pow_right₀ (hx.trans hy) h))

theorem log_le_record_scale (hn : 0 < n) (hlog : 1 + log (2 + n) ≤ B) : log n ≤ B := by
  have hh := log_le_log hn (show n ≤ 2+n by linarith)
  linarith only [hh,hlog]

theorem mesh_cost_small (hL : 100 ≤ L) (hB : L ≤ B) (hn : B ^ 1100 ≤ n)
    (hb : 4*b + 3 ≤ L) :
    1/n + (4*b+2) * (1/L ^ 100) ≤ 1/L ^ 90 := by
  have hL₁ : 1 ≤ L := by linarith
  have hBp := zero_lt_one.trans_le (hL₁.trans hB)
  have he := (one_div_le_one_div_of_le (pow_pos hBp _)
    hn).trans (reciprocal_power_mono hL₁ hB (show 100 ≤ 1100 by decide))
  refine (add_le_add he le_rfl).trans ?_
  rw [mul_one_div,← add_div]
  exact absorb_div_power hL₁ (by linarith only [hb]) (by decide)

theorem root_observation_small (hB : 1 ≤ B) (hr : B ^ 1000 ≤ r)
    (hpr : p*r ≤ 1) : √p ≤ 1 / B ^ 500 := by
  have hp := zero_lt_one.trans_le hB
  have hh : p ≤ 1 / B ^ 1000 :=
    ((le_div_iff₀ ((pow_pos hp _).trans_le hr)).mpr hpr).trans
      (one_div_le_one_div_of_le (pow_pos hp _) hr)
  refine (sqrt_le_sqrt hh).trans_eq ?_
  rw [sqrt_div (by norm_num), sqrt_one, show 1000 = 500 * 2 by decide,
    pow_mul,sqrt_sq (pow_pos hp _).le]

theorem lower_scale_length (hL : 1 ≤ L) (hB : L ≤ B) (hn : B ^ 1100 ≤ n) :
    1 ≤ B ∧ B ≤ n ∧ B ^ 800 ≤ n ∧ 1 ≤ n := by
  have hb := hL.trans hB
  have ht := (le_self_pow₀ hb (by decide : 1100 ≠ 0)).trans hn
  exact ⟨hb,ht,(pow_le_pow_right₀ hb (by decide : 800 ≤ 1100)).trans hn,hb.trans ht⟩

end FPP3
