module

public import FPP3.Prism.FineCollision
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Summing the two error terms in the collision bound
-/

public section

open Real

namespace FPP3

theorem exp_inverse_power {x t : ℝ} (hx : 0 < x) (k : ℕ) (h : k * log x ≤ t) :
    exp (-t) ≤ 1 / x ^ k := by
  refine (exp_le_exp.mpr (neg_le_neg h)).trans_eq ?_
  rw [exp_neg, exp_nat_mul, exp_log hx, one_div]

theorem half_power_le_inverse {x t : ℝ} (hx : 0 < x) (k : ℕ) (h : k * log x ≤ t * log 2) :
    (1 / 2 : ℝ) ^ ⌈t⌉₊ ≤ 1 / x ^ k := by
  have hh := exp_inverse_power hx k (h.trans
    (mul_le_mul_of_nonneg_right (Nat.le_ceil t) (log_nonneg (by norm_num))))
  rw [exp_neg, exp_nat_mul, exp_log (by norm_num)] at hh
  simpa only [one_div, inv_pow] using hh

theorem summed_occupation_error {a b β n r j : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hn : 1 ≤ n) (hjn : j ≤ n)
    (h : 4 * log (2 + n) ≤ β * r * log 2) :
    j * occupationError a b β n r ≤ 2 * (4 + 3 * ((b + 1) / a)) ^ 3 := by
  let B := 4 + 3 * ((b + 1) / a)
  have hn' : 0 < n := zero_lt_one.trans_le hn
  have hx : 0 < 2 + n := by positivity
  have hu : (⌈3 * (1 + (b * n + 1) / a)⌉₊ : ℝ) ≤ B * (2 + n) := by
    refine (Nat.ceil_lt_add_one (show 0 ≤ 3 * (1 + (b * n + 1) / a) by positivity)).le.trans ?_
    unfold B
    field_simp
    linarith only [mul_pos ha hn', ha, hb, hn']
  have hv := half_power_le_inverse hx 4 (t := β * r) (by norm_num; exact h)
  have hj' : j ≤ 2 + n := by linarith
  unfold occupationError
  calc
    _ ≤ (2 + n) * (2 * ((B * (2 + n)) ^ 3 * (1 / (2 + n) ^ 4))) := by gcongr
    _ = _ := by unfold B; field_simp

theorem summed_alignment_error {n t j : ℝ}
    (hn : 1 ≤ n) (hjn : j ≤ n) (ht : log (2 + n) ≤ t ^ 2) :
    j * (4 * exp (-(t ^ 2))) ≤ 4 := by
  have hx : 0 < 2 + n := by linarith
  have h := exp_inverse_power hx 1 (t := t ^ 2) (by simpa using ht)
  rw [pow_one] at h
  have hj' : j ≤ 2 + n := by linarith
  calc
    _ ≤ (2 + n) * (4 * (1 / (2 + n))) := by gcongr
    _ = _ := by field_simp

theorem collision_cutoff (H : ℝ) {r₀ β : ℝ} (hr₀ : 1 ≤ r₀) (hβ : 0 < β) :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ {n r : ℝ}, 1 ≤ n → B * (1 + log (2 + n)) ^ 3 ≤ r →
      r₀ ≤ r ∧ 4 * log (2 + n) ≤ β * r * log 2 ∧
        ∃ t : ℝ, 0 < t ∧ log (2 + n) ≤ t ^ 2 ∧ H * (log (2 + n) * t) ^ 2 ≤ r := by
  let B := max r₀ (max H (4 / (β * log 2)))
  have h₁ : r₀ ≤ B := le_max_left _ _
  have h₂ : H ≤ B := (le_max_left _ _).trans (le_max_right _ _)
  have h₃ : 4 / (β * log 2) ≤ B := (le_max_right _ _).trans (le_max_right _ _)
  have hB := hr₀.trans h₁
  refine ⟨B, hB, fun {n r} hn hr => ?_⟩
  let L := log (2 + n)
  have hL : 0 < L := log_pos (by linarith)
  have h1 : 1 ≤ 1 + L := le_add_of_nonneg_right hL.le
  have h2 : L ≤ (1 + L) ^ 3 := (le_add_of_nonneg_left zero_le_one).trans
    (by simpa only [pow_one] using (pow_le_pow_right₀ h1 (show 1 ≤ 3 by decide)))
  have hlog : 0 < log 2 := log_pos (by norm_num)
  refine ⟨h₁.trans ((le_mul_of_one_le_right (zero_le_one.trans hB) (one_le_pow₀ h1)).trans hr), ?_,
    √L, sqrt_pos.mpr hL, (sq_sqrt hL.le).ge, ?_⟩
  · have hh : 4 / (β * log 2) * L ≤ r :=
      (mul_le_mul h₃ h2 hL.le (zero_le_one.trans hB)).trans hr
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)] at hh
    linarith only [hh]
  rw [mul_pow, sq_sqrt hL.le]
  have hl : log (2 + n) ^ 2 * L ≤ (1 + L) ^ 3 := by
    rw [show log (2 + n) ^ 2 * L = L ^ 3 from (pow_succ _ _).symm]
    exact pow_le_pow_left₀ hL.le (le_add_of_nonneg_left zero_le_one) _
  exact (mul_le_mul h₂ hl (by positivity) (zero_le_one.trans hB)).trans hr

end FPP3
