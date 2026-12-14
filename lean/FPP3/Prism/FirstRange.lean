module

public import FPP3.Prism.FirstDyadic
public import FPP3.Prism.SavingPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform scale conditions at every first-row exposure level

The lower logarithmic margin ensures the integer strip radius is
well defined even after subtracting the first-row offset.
-/

public section

open Real

namespace FPP3

variable {n B : ℝ} {k : ℕ}

theorem first_level_range (hn : 0 < n) (hL : 2048 ≤ log n)
    (hB : log n ≤ B) (hBn : B ^ 11000 ≤ n) (hk : k ∈ exposureLevels n) :
    B ^ 1100 ≤ (2 : ℝ) ^ k ∧ (2 : ℝ) ^ (k+2) ≤ n := by
  have hl : 1 ≤ log n := by linarith
  have hb := zero_lt_one.trans_le (hl.trans hB)
  have hK : 20 ≤ scaleCount n := by
    exact_mod_cast (show (20 : ℝ) ≤ scaleCount n from
      (show 20 ≤ log n by linarith).trans (scaleCount_comparison hn hL).1)
  have hn' := (log_nonneg_iff hn).mp (zero_le_one.trans hl)
  obtain ⟨hlow,hhigh⟩ := scaleCount_dyadic hn'
  obtain ⟨h₁,h₂⟩ := mem_exposureLevels.mp hk
  constructor
  · rw [← pow_le_pow_iff_left₀ (by positivity) (by positivity) (show 10 ≠ 0 by decide),
      ← pow_mul,← pow_mul]
    exact hBn.trans (hhigh.le.trans (pow_le_pow_right₀ (by norm_num) (by omega)))
  exact (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2)
    (by omega : k+2 ≤ scaleCount n)).trans hlow

theorem first_level_depth (hn : 0 < n) (hL : 2048 ≤ log n)
    (hB : log n ≤ B) (hBn : B ^ 11000 ≤ n) (hk : k ∈ exposureLevels n) :
    firstDepthIndex n ≤ k ∧ B ^ 1000 ≤ (firstRadius n k : ℝ) ∧
      2 * (firstRadius n k : ℝ) ≤ n / 2 := by
  obtain ⟨h₁,h₂⟩ := first_level_range hn hL hB hBn hk
  have hl : 1 ≤ log n := by linarith
  have hb := hl.trans hB
  have hh := (firstDepthIndex_log hn hL).2.trans
    (pow_le_pow_left₀ (zero_le_one.trans hl) hB 11)
  have hu : B ^ 1000 * (2 : ℝ) ^ firstDepthIndex n ≤ 2 ^ k := by
    refine (mul_le_mul_of_nonneg_left hh (pow_pos (zero_lt_one.trans_le hb) _).le).trans ?_
    rw [← pow_add]
    exact (pow_le_pow_right₀ hb (by decide : 1000 + 11 ≤ 1100)).trans h₁
  have hdepth : firstDepthIndex n ≤ k :=
    (pow_le_pow_iff_right₀ (by norm_num : (1 : ℝ) < 2)).mp
      ((le_mul_of_one_le_left (by positivity) (one_le_pow₀ hb)).trans hu)
  unfold firstRadius
  push_cast
  refine ⟨hdepth,?_,?_⟩
  · rw [pow_sub₀ _ (by norm_num) hdepth,← div_eq_mul_inv,le_div_iff₀ (by positivity)]
    exact hu
  rw [le_div_iff₀ (by norm_num)]
  refine le_trans ?_ h₂
  rw [mul_comm (2 : ℝ),← pow_succ,← pow_succ]
  exact pow_le_pow_right₀ (by norm_num) (by omega)

theorem first_level_product (h : firstDepthIndex n ≤ k) :
    exposureVariance k * (firstRadius n k : ℝ) = 1 / (2 : ℝ) ^ firstDepthIndex n := by
  unfold exposureVariance firstRadius
  push_cast
  rw [pow_sub₀ _ (by norm_num) h]
  field_simp

theorem first_level_conditions (hn : 0 < n) (hL : 2048 ≤ log n)
    (hB : log n ≤ B) (hBn : B ^ 11000 ≤ n) (hk : k ∈ exposureLevels n) :
    0 < exposureVariance k ∧ B ^ 1000 ≤ (firstRadius n k : ℝ) ∧
      2 * (firstRadius n k : ℝ) ≤ n / 2 ∧
      1 / log n ^ 11 ≤ exposureVariance k * (firstRadius n k : ℝ) ∧
      exposureVariance k * (firstRadius n k : ℝ) ≤ 1 / log n ^ 10 := by
  obtain ⟨hh,h₁,h₂⟩ := first_level_depth hn hL hB hBn hk
  obtain ⟨hl,hu⟩ := firstDepthIndex_log hn hL
  rw [first_level_product hh]
  exact ⟨by unfold exposureVariance; positivity,h₁,h₂,
    one_div_le_one_div_of_le (by positivity) hu,
    one_div_le_one_div_of_le (pow_pos (by linarith : 0 < log n) _) hl⟩

end FPP3
