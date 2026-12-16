module

public import FPP3.Scale.Error
public import FPP3.Scale.Gap
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Numerical contradiction at the exponent 50/1099
-/

public section

open Real

namespace FPP3

theorem scale_length_factor (n : ℕ) :
    (2 : ℝ) ^ (1099 * n / 50) = (2 : ℝ) ^ (949 * n / 50) * ((2 : ℝ) ^ n) ^ 3 := by
  rw [← pow_mul, ← pow_add]
  congr 1
  omega

theorem scale_aux_factor (r : ℕ) :
    ((64 : ℝ) ^ (30 * r)) ^ 2 = ((2 : ℝ) ^ r) ^ 360 := by
  rw [show (64 : ℝ) = 2 ^ 6 by norm_num, ← pow_mul, ← pow_mul, ← pow_mul (2 : ℝ) r]
  congr 1
  omega

theorem scale_square_factor (C K : ℝ) (r n : ℕ) :
    4 * (C * 64 ^ (30 * r) * K ^ (n + r + 2)) ^ 2 * ((2 : ℝ) ^ r) ^ 374 =
      4 * C ^ 2 * ((2 : ℝ) ^ r) ^ 734 * (K ^ 2) ^ (n + r + 2) := by
  rw [mul_pow, mul_pow, scale_aux_factor, ← pow_mul K, pow_mul' K]
  ring

/-- Uniform in the reference mass, budget and number of positions.
The dyadic size index is `n+r+2` and the one-change price index is `30*r`. -/
theorem scale_contradiction {K P C : ℝ} (hK : 1 < K) (hK' : (K ^ 2) ^ 50 < 2 ^ 949)
    (hP : 0 < P) (hC : 0 < C) :
    ∃ L : ℕ, 1000 ≤ L ∧ ∀ n r : ℕ, L * r ≤ n → 16 ≤ r →
      let Q := (2 : ℝ) ^ r
      let M := (2 : ℝ) ^ (1099 * n / 50)
      ∀ {U V N H B : ℝ}, 1 / Q ^ 20 ≤ U → V ≤ 1 / M → M / Q ^ 42 ≤ N →
        0 < H → H ≤ Q ^ 50 * M * 2 ^ n → 0 ≤ B → B ≤ Q ^ 200 * 2 ^ (2 * n) →
        U ≤ P * V + (C * 64 ^ (30 * r) * K ^ (n + r + 2)) * √(H * B) / N → False := by
  obtain ⟨L, hL, hg⟩ := scale_gap (one_lt_pow₀ hK (show (2 : ℕ) ≠ 0 by decide)) hK' hP hC
  refine ⟨L, hL, ?_⟩
  intro n r hn hr Q M U V N H B hU hV hN hH hH' hB hB' h
  obtain ⟨hv, ha⟩ := hg n r hn hr
  rw [pow_mul' (2 : ℝ) 2 n] at hB'
  refine scale_incompatible (by unfold M; positivity) (by unfold Q; positivity)
    hP hU hV hN hH hH' hB hB' hv ?_ h
  unfold Q M
  rw [scale_square_factor, scale_length_factor]
  exact mul_lt_mul_of_pos_right ha (by positivity)

end FPP3
