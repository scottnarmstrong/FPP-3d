module

public import FPP3.Orbit.Labels
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Integer tests for a single transition between scale labels
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {E : Type*} {P : E → Prop} {Z : E → E} {S : E → ℕ → ℝ}
    {φ : E → ℝ} {a b c d C M : ℝ} {x : E}

/-- i and j are the labels before and after the doubling. The factors
of two give one unit of slack on the integer scale. -/
def PowerWindow (p q r k i j : ℕ) (R : ℝ) : Prop :=
  (2:ℝ)^(p*k+i+1) ≤ R^(r*k)*2^j ∧ R^(r*k)*2^(j+1) ≤ 2^(q*k+i)

theorem log_two_mono {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    log x/log 2 ≤ log y/log 2 ↔ x ≤ y := by
  rw [div_le_div_iff_of_pos_right (log_pos (by norm_num : (1:ℝ) < 2)),log_le_log_iff hx hy]

theorem log_power_two (n : ℕ) : log ((2:ℝ)^n)/log 2 = n := by
  rw [log_pow,mul_div_cancel_right₀ _ (log_pos (by norm_num : (1:ℝ) < 2)).ne']

theorem log_grid_product {R : ℝ} (hR : 0 < R) (n i : ℕ) :
    log (R^n*2^i)/log 2 = n*(log R/log 2)+i := by
  rw [log_mul (by positivity) (by positivity),add_div,log_power_two,log_pow,mul_div_assoc]

theorem power_window_iff (p q r k i j : ℕ) {R : ℝ} (hR : 0 < R) :
    PowerWindow p q r k i j R ↔
      (p:ℝ)*k+i+1 ≤ ((r*k:ℕ):ℝ)*(log R/log 2)+j ∧
      ((r*k:ℕ):ℝ)*(log R/log 2)+j+1 ≤ (q:ℝ)*k+i := by
  unfold PowerWindow
  rw [← log_two_mono (by positivity) (by positivity),
    ← log_two_mono (show 0 < R^(r*k)*2^(j+1) by positivity) (by positivity),
    log_power_two,log_power_two,log_grid_product hR,log_grid_product hR]
  simp only [Nat.cast_add,Nat.cast_one,Nat.cast_mul,add_assoc]

theorem tick_units (p k : ℕ) {r : ℕ} (hr : 0 < r) :
    (p:ℝ)/r * ((r*k:ℕ):ℝ) = (p:ℝ)*k := by
  rw [Nat.cast_mul,← mul_assoc,div_mul_cancel₀ _ (by positivity)]

end FPP3
