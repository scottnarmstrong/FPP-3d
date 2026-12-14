module

public import FPP3.Prism.Sequence
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dyadic exposure levels and the initial row

For K equal to the integer part of the base-two logarithm,
the exposure levels satisfy 3K/20 ≤ k ≤ K/4. The number h below
is the negative of the first row index, so the first strip length
is the integer power of two with exponent k − h.
-/

@[expose] public section

open Real

namespace FPP3

noncomputable def exposureLevels (n : ℝ) : Finset ℕ :=
  Finset.Icc ((3 * scaleCount n + 19) / 20) (scaleCount n / 4)

noncomputable def firstDepthIndex (n : ℝ) : ℕ :=
  ⌈log ((scaleCount n : ℝ) ^ 10) / log 2⌉₊

noncomputable def exposureVariance (k : ℕ) : ℝ := 1 / (2 : ℝ) ^ k

noncomputable def firstRadius (n : ℝ) (k : ℕ) : ℕ := 2 ^ (k - firstDepthIndex n)

variable {n : ℝ} {k : ℕ}

theorem mem_exposureLevels :
    k ∈ exposureLevels n ↔ 3 * scaleCount n ≤ 20 * k ∧ 4 * k ≤ scaleCount n := by
  rw [exposureLevels,Finset.mem_Icc]
  omega

theorem exposureLevels_card (h : 20 ≤ scaleCount n) :
    scaleCount n ≤ 20 * (exposureLevels n).card ∧ (exposureLevels n).card ≤ scaleCount n := by
  rw [exposureLevels,Nat.card_Icc]
  omega

theorem scaleCount_comparison (hn : 0 < n) (hL : 2048 ≤ log n) :
    log n ≤ (scaleCount n : ℝ) ∧ (scaleCount n : ℝ) ≤ 2 * log n := by
  have hp := log_pos (by norm_num : (1 : ℝ) < 2)
  have hn' : 1 ≤ n := (log_nonneg_iff hn).mp (by linarith)
  have h₀ : (0 : ℝ) ≤ scaleCount n := Nat.cast_nonneg _
  have hh : log n < ((scaleCount n : ℝ) + 1) * log 2 :=
    (div_lt_iff₀ hp).mp (Nat.lt_floor_add_one (log n / log 2))
  have hl := mul_le_mul_of_nonneg_left (show log 2 ≤ 3 / 4 by linarith [log_two_lt_d9])
    (show 0 ≤ (scaleCount n : ℝ) + 1 by linarith)
  have hr := mul_le_mul_of_nonneg_left (show 1 / 2 ≤ log 2 by linarith [log_two_gt_d9]) h₀
  exact ⟨by linarith only [hh,hl,hL],by linarith only [hr,scaleCount_mul_log_two_le hn']⟩

theorem scaleCount_dyadic (hn : 1 ≤ n) :
    (2 : ℝ) ^ scaleCount n ≤ n ∧ n < (2 : ℝ) ^ (scaleCount n + 1) := by
  have hp := zero_lt_one.trans_le hn
  have hl := log_pos (by norm_num : (1 : ℝ) < 2)
  rw [← log_le_log_iff (by positivity) hp,← log_lt_log_iff hp (by positivity),log_pow,log_pow]
  push_cast
  exact ⟨scaleCount_mul_log_two_le hn,(div_lt_iff₀ hl).mp (Nat.lt_floor_add_one _)⟩

theorem firstDepthIndex_bounds (hK : 1 ≤ (scaleCount n : ℝ)) :
    (scaleCount n : ℝ) ^ 10 ≤ (2 : ℝ) ^ firstDepthIndex n ∧
    (2 : ℝ) ^ firstDepthIndex n ≤ 2 * (scaleCount n : ℝ) ^ 10 := by
  let X := (scaleCount n : ℝ) ^ 10
  have hp : 0 < X := pow_pos (zero_lt_one.trans_le hK) _
  have hl := log_pos (by norm_num : (1 : ℝ) < 2)
  have hn : 0 ≤ log X / log 2 := div_nonneg (log_nonneg (one_le_pow₀ hK)) hl.le
  have hh : log X ≤ firstDepthIndex n * log 2 :=
    (div_le_iff₀ hl).mp (Nat.le_ceil (log X / log 2))
  have ht := mul_le_mul_of_nonneg_right (Nat.ceil_lt_add_one hn).le hl.le
  rw [add_mul,div_mul_cancel₀ _ hl.ne',one_mul] at ht
  change X ≤ (2 : ℝ) ^ firstDepthIndex n ∧ (2 : ℝ) ^ firstDepthIndex n ≤ 2 * X
  constructor
  · rw [← log_le_log_iff hp (by positivity),log_pow 2]
    exact hh
  rw [← log_le_log_iff (by positivity) (by positivity),log_pow 2,
    log_mul (by norm_num) hp.ne',add_comm (log 2)]
  exact ht

theorem firstDepthIndex_log (hn : 0 < n) (hL : 2048 ≤ log n) :
    log n ^ 10 ≤ (2 : ℝ) ^ firstDepthIndex n ∧
      (2 : ℝ) ^ firstDepthIndex n ≤ log n ^ 11 := by
  obtain ⟨h₁,h₂⟩ := scaleCount_comparison hn hL
  have hl : 1 ≤ log n := by linarith
  obtain ⟨hh,ht⟩ := firstDepthIndex_bounds (hl.trans h₁)
  refine ⟨(pow_le_pow_left₀ (zero_le_one.trans hl) h₁ _).trans hh,ht.trans ?_⟩
  refine (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (Nat.cast_nonneg _) h₂ 10)
    (by norm_num : (0 : ℝ) ≤ 2)).trans ?_
  rw [mul_pow,← mul_assoc,show 11 = 10 + 1 by decide,pow_succ' _ 10]
  exact mul_le_mul_of_nonneg_right (by norm_num; exact hL)
    (pow_pos (zero_lt_one.trans_le hl) _).le

end FPP3
