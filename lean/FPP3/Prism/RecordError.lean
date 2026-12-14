module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the losses in the typical-record estimate
-/

public section

namespace FPP3

variable {B n x m j e C V : ℝ}

theorem scaled_variance (hB : 0 < B) (hV : V ≤ B ^ 2) (k : ℕ) :
    V ≤ (B / B ^ k) ^ 2 * (B ^ k) ^ 2 := by
  rwa [← mul_pow, div_mul_cancel₀ _ (pow_pos hB _).ne']

private theorem square_ratio_error (hB : 1 ≤ B) (k : ℕ) (hk : 40 ≤ k) :
    (B / B ^ k) ^ 2 ≤ 1 / B ^ 68 := by
  have hp := zero_lt_one.trans_le hB
  rw [div_pow, div_le_div_iff₀ (by positivity) (by positivity), one_mul, ← pow_add, ← pow_mul]
  exact pow_le_pow_right₀ hB (by omega)

private theorem list_error (hB : 1 ≤ B) (hn : 0 < n) (hm : m ≤ n * B ^ 250) :
    m * (2 * (B ^ 80 / n * (B / B ^ 400))) ≤ 2 / B ^ 68 := by
  have hp := zero_lt_one.trans_le hB
  refine (mul_le_mul_of_nonneg_right hm (by positivity)).trans ?_
  calc
    _ = 2 / B ^ 69 := by field_simp
    _ ≤ _ := div_le_div_of_nonneg_left (by positivity) (by positivity)
      (pow_le_pow_right₀ hB (by decide))

private theorem energy_error (hB : 1 ≤ B) (hn : 0 < n) (hj : n ≤ B * j)
    (he : e ≤ 2 * C * (B ^ 4) ^ 2 * (1 + V))
    (hC : C ≤ B) (hV : 0 ≤ V) (hv : V ≤ B ^ 2) :
    e / (B ^ 80 / n) ≤ j * (4 / B ^ 68) := by
  have hp := zero_lt_one.trans_le hB
  have he' : e ≤ 4 * B ^ 11 := by
    have hh := one_le_pow₀ hB (n := 2)
    have h₁ := mul_le_mul_of_nonneg_right hC
      (show 0 ≤ 2 * (B ^ 4) ^ 2 * (1 + V) by positivity)
    have h₂ := mul_le_mul_of_nonneg_left (show 1 + V ≤ 2 * B ^ 2 by linarith)
      (show 0 ≤ 2 * B * (B ^ 4) ^ 2 by positivity)
    linarith only [he, h₁, h₂]
  rw [div_div_eq_mul_div]
  refine (div_le_div_of_nonneg_right (mul_le_mul he' hj hn.le (by positivity))
    (by positivity)).trans_eq ?_
  field_simp

theorem crossing_error_bound (hB : 100 ≤ B) (hn : B ^ 800 ≤ n) (hj : n ≤ B * j)
    (hx : x ≤ 2 / n) (hm : m ≤ n * B ^ 250)
    (he : e ≤ 2 * C * (B ^ 4) ^ 2 * (1 + V))
    (hC : C ≤ B) (hV : 0 ≤ V) (hv : V ≤ B ^ 2) :
    j * (x + (B / B ^ 400) ^ 2 +
      (8 * (B / B ^ 40) ^ 2 + m * (2 * (B ^ 80 / n * (B / B ^ 400))))) +
      e / (B ^ 80 / n) ≤ j / B ^ 60 := by
  have hB' : 1 ≤ B := by linarith
  have hp := zero_lt_one.trans_le hB'
  have hn' := (pow_pos hp _).trans_le hn
  have hj' : 0 ≤ j := nonneg_of_mul_nonneg_right (hn'.le.trans hj) hp
  have hx' := hx.trans (div_le_div_of_nonneg_left (by positivity) (pow_pos hp 68)
    ((pow_le_pow_right₀ hB' (show 68 ≤ 800 by decide)).trans hn))
  have h₁ := square_ratio_error hB' 400 (by decide)
  have h₂ := mul_le_mul_of_nonneg_left (square_ratio_error hB' 40 le_rfl) (by norm_num : (0 : ℝ) ≤ 8)
  have h₃ := list_error hB' hn' hm
  have h₄ := energy_error hB' hn' hj he hC hV hv
  refine (add_le_add (mul_le_mul_of_nonneg_left
    (add_le_add (add_le_add hx' h₁) (add_le_add h₂ h₃)) hj') h₄).trans ?_
  calc
    _ = j * (17 / B ^ 68) := by ring
    _ ≤ j * (1 / B ^ 60) := by
      refine mul_le_mul_of_nonneg_left ?_ hj'
      rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
      have h₅ : 17 ≤ B ^ 8 := (show 17 ≤ B by linarith).trans (le_self_pow₀ hB' (by decide))
      simpa only [← pow_add] using mul_le_mul_of_nonneg_right h₅ (pow_pos hp 60).le
    _ = _ := by ring

end FPP3
