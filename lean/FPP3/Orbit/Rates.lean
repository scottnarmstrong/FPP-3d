module

public import FPP3.Orbit.PowerWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Numerical thresholds for the candidate exponents
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {E : Type*} {P : E → Prop} {Z : E → E} {S : E → ℕ → ℝ}
    {φ : E → ℝ} {a b c d C M : ℝ} {x : E}

theorem lower_rate {R : ℝ} (n j : ℕ) (hn : 0 < n)
    (h : (2:ℝ)^j < R^n) : (j:ℝ)/n < log R/log 2 := by
  have he := log_lt_log (by positivity : (0:ℝ) < 2^j) h
  rw [log_pow,log_pow] at he
  rw [div_lt_div_iff₀ (by positivity) (log_pos (by norm_num : (1:ℝ) < 2)),mul_comm (log R)]
  exact he

theorem upper_rate {R : ℝ} (n j : ℕ) (hn : 0 < n) (hr : 0 < R)
    (h : R^n < (2:ℝ)^j) : log R/log 2 < (j:ℝ)/n := by
  have he := log_lt_log (pow_pos hr _) h
  rw [log_pow,log_pow] at he
  rw [div_lt_div_iff₀ (log_pos (by norm_num : (1:ℝ) < 2)) (by positivity),mul_comm (log R)]
  exact he

theorem broad_bracket :
    23/100 < log (1173/1000)/log 2 ∧ log (1189/1000)/log 2 < 25/100 := by
  constructor
  · have h := lower_rate (R := 1173/1000) 100 23 (by decide) (by norm_num)
    norm_num at h ⊢
    exact h
  have h := upper_rate (R := 1189/1000) 4 1 (by decide) (by norm_num) (by norm_num)
  norm_num at h ⊢
  exact h

theorem narrow_bracket :
    24/100 < log (1181/1000)/log 2 ∧ log (5913/5000)/log 2 < 242/1000 := by
  constructor
  · have h := lower_rate (R := 1181/1000) 25 6 (by decide) (by norm_num)
    norm_num at h ⊢
    exact h
  have h := upper_rate (R := 5913/5000) 500 121 (by decide) (by norm_num) (by
    rw [div_pow,div_lt_iff₀ (by positivity)]
    exact_mod_cast (show (5913:ℕ)^500 < 2^121 * 5000^500 by decide +kernel))
  norm_num at h ⊢
  exact h

theorem seven_of_power {R : ℝ} (hr : 0 < R) :
    log R/log 2 = 7/29 ↔ R^29 = 128 := by
  rw [← log_injOn_pos.eq_iff (by positivity : 0 < R^29) (by norm_num : (0:ℝ) < 128),
    show (128:ℝ) = 2^7 by norm_num,log_pow,log_pow,
    div_eq_div_iff (log_pos (by norm_num : (1:ℝ) < 2)).ne' (by norm_num)]
  norm_num
  constructor <;> intro he <;> linarith only [he]

end FPP3
