module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Absorbing the powers of the auxiliary scale

The strict inequality for the square of the counting factor allows one
fixed ratio between the two scale indices.
-/

public section

namespace FPP3

theorem scale_geometric_gap {d B : ℝ} (hd : 1 < d) (hb : 0 ≤ B) :
    ∃ L : ℕ, 1000 ≤ L ∧ ∀ n r : ℕ, L * r ≤ n → 16 ≤ r → B ^ r < d ^ n := by
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt B hd
  refine ⟨max 1000 m, le_max_left _ _, ?_⟩
  intro n r hn hr
  have he := (Nat.mul_le_mul_right r (le_max_right 1000 m)).trans hn
  refine (pow_lt_pow_left₀ hm hb (show r ≠ 0 by omega)).trans_le ?_
  rw [← pow_mul]
  exact pow_le_pow_right₀ hd.le he

/-- The factor 2 accounts for rounding the exponent down. -/
theorem scale_floor_gap {A B : ℝ} (hA : 0 < A) (ha : A ^ 50 < 2 ^ 949) (hB : 0 ≤ B) :
    ∃ L : ℕ, 1000 ≤ L ∧ ∀ n r : ℕ, L * r ≤ n → 16 ≤ r →
      B ^ r * A ^ n < (2 : ℝ) ^ (949 * n / 50) := by
  have hd : 1 < (2 : ℝ) ^ 949 / A ^ 50 := (one_lt_div (by positivity)).mpr ha
  obtain ⟨L,hL,h⟩ := scale_geometric_gap hd (by positivity : 0 ≤ (2 * B) ^ 50)
  refine ⟨L,hL,?_⟩
  intro n r hn hr
  have hh := h n r hn hr
  rw [div_pow, lt_div_iff₀ (by positivity), pow_right_comm (2*B), pow_right_comm A,
      ← mul_pow, ← pow_mul] at hh
  have hu : (2 * B) ^ r * A ^ n < (2 : ℝ) ^ (949 * n / 50 + 1) := by
    refine lt_of_not_ge ?_
    intro hge
    have hu := pow_le_pow_left₀ (by positivity) hge 50
    rw [← pow_mul (2 : ℝ)] at hu
    exact hh.not_ge ((pow_le_pow_right₀ (by norm_num) (by omega)).trans hu)
  apply (mul_lt_mul_iff_right₀ (by norm_num : (0 : ℝ) < 2)).mp
  rw [← pow_succ']
  refine lt_of_le_of_lt ?_ hu
  rw [mul_pow,← mul_assoc]
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (le_self_pow₀ (by norm_num) (by omega)) (by positivity))
      (by positivity)

theorem scale_gap {A P C : ℝ} (hA : 1 < A) (ha : A ^ 50 < 2 ^ 949)
    (hp : 0 < P) (hc : 0 < C) :
    ∃ L : ℕ, 1000 ≤ L ∧ ∀ n r : ℕ, L * r ≤ n → 16 ≤ r →
      2 * P * ((2 : ℝ) ^ r) ^ 20 < 2 ^ (1099 * n / 50) ∧
      4 * C ^ 2 * ((2 : ℝ) ^ r) ^ 734 * A ^ (n + r + 2) < (2 : ℝ) ^ (949 * n / 50) := by
  let S := 1 + 2 * P + 4 * C ^ 2 * A ^ 2
  have hs : 1 ≤ S := by unfold S; linarith [show 0 ≤ 4 * C ^ 2 * A ^ 2 by positivity]
  have hA' := zero_lt_one.trans hA
  have hb : 0 ≤ S * (2 : ℝ) ^ 734 * A := by positivity
  obtain ⟨L, hL, h⟩ := scale_floor_gap hA' ha hb
  refine ⟨L, hL, ?_⟩
  intro n r hn hr
  have hu := h n r hn hr
  rw [mul_pow, mul_pow, pow_right_comm (2 : ℝ) 734 r] at hu
  have hs' := le_self_pow₀ hs (show r ≠ 0 by omega)
  constructor
  · have he : 2 * P ≤ S := by unfold S; linarith [show 0 ≤ 4 * C ^ 2 * A ^ 2 by positivity]
    have hq : (1 : ℝ) ≤ 2 ^ r := one_le_pow₀ (by norm_num)
    have hq' := pow_le_pow_right₀ hq (show 20 ≤ 734 by decide)
    refine lt_of_le_of_lt ?_ (hu.trans_le (pow_le_pow_right₀ (by norm_num) (by omega)))
    exact (mul_le_mul (he.trans hs') hq' (by positivity) (by positivity)).trans
      ((le_mul_of_one_le_right (by positivity) (one_le_pow₀ hA.le)).trans
        (le_mul_of_one_le_right (by positivity) (one_le_pow₀ hA.le)))
  · have he : 4 * C ^ 2 * A ^ 2 ≤ S := le_add_of_nonneg_left (by positivity)
    rw [pow_add, pow_add A n]
    refine lt_of_le_of_lt ?_ hu
    calc
      _ = 4 * C ^ 2 * A ^ 2 * ((2 : ℝ) ^ r) ^ 734 * A ^ r * A ^ n := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (he.trans hs') (by positivity))
          (by positivity)) (by positivity)

end FPP3
