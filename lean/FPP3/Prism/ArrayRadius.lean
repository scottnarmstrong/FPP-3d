module

public import FPP3.Prism.ArrayBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous width bounds for every entry of the array
-/

public section

open Real

namespace FPP3

variable {n B η : ℝ} {j k : ℕ}

theorem radius_square_le (hB : 1 ≤ B) (hBn : B^11000 ≤ n) (hk : k ∈ exposureLevels n)
    {r : ℝ} (hr : 0 ≤ r) (hS : √(exposureVariance k * r) ≤ B^1100) :
    r^2 ≤ n := by
  have hn := (one_le_pow₀ hB).trans hBn
  have hp := zero_lt_one.trans_le hB
  have hh := (sqrt_le_iff.mp hS).2
  rw [exposureVariance,div_mul_eq_mul_div,one_mul,div_le_iff₀ (by positivity),← pow_mul] at hh
  have h₁ := (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2)
    (mem_exposureLevels.mp hk).2).trans (scaleCount_dyadic hn).1
  have h₂ : B^((1100 * 2) * 4) ≤ n := (pow_le_pow_right₀ hB (by decide)).trans hBn
  rw [← pow_le_pow_iff_left₀ (sq_nonneg r) (zero_le_one.trans hn) (by decide : 2 ≠ 0),
    ← pow_mul,show 2*2 = (4 : ℕ) by decide]
  refine (pow_le_pow_left₀ hr hh 4).trans ?_
  rw [mul_pow,← pow_mul,← pow_mul,Nat.mul_comm k 4,sq n]
  exact mul_le_mul h₂ h₁ (by positivity) (zero_le_one.trans hn)

theorem rowSize_floor (hn : 0 < n) (hL : 2048 ≤ log n) (j : ℕ) :
    1 / log n ^ 6 ≤ rowSize n j := by
  have hl : 1 ≤ log n := by linarith
  have hp := zero_lt_one.trans_le hl
  refine le_trans ?_ (rowSize_mono n (Nat.zero_le j))
  rw [rowSize,pow_zero,le_sqrt (by positivity) (by positivity),div_pow,one_pow,← pow_mul]
  exact one_div_le_one_div_of_le (by positivity) ((firstDepthIndex_log hn hL).2.trans
    (pow_le_pow_right₀ hl (by decide)))

theorem rowSize_ceiling (hB : 1 ≤ B) (hη : 1 ≤ η*B^1100) (hη' : η ≤ 1)
    (hj : j ≤ lastRow n B η) : rowSize n j ≤ B^1100 := by
  have hb := zero_lt_one.trans_le hB
  exact (rowSize_mono n hj).trans ((div_le_one (pow_pos hb _)).mp
    ((lastRow_ratio hB hη).2.trans hη'))

theorem rowRadius_bounds (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hBn : B^11000 ≤ n) (hη : 1 ≤ η*B^1100) (hη' : η ≤ 1)
    (hj : j ≤ lastRow n B η) (hk : k ∈ exposureLevels n) :
    B^1000 ≤ (rowRadius n j k : ℝ) ∧ (rowRadius n j k : ℝ)^2 ≤ n ∧
      1 / log n ^ 6 ≤ √(exposureVariance k * rowRadius n j k) ∧
      √(exposureVariance k * rowRadius n j k) = rowSize n j ∧ rowSize n j ≤ B^1100 := by
  obtain ⟨hd,hr,_⟩ := first_level_depth hn hL hB hBn hk
  have hb : 1 ≤ B := by linarith
  have hu := rowSize_ceiling hb hη hη' hj
  have he := rowSize_eq hd j
  refine ⟨hr.trans ?_,radius_square_le hb hBn hk (Nat.cast_nonneg _) (he.trans_le hu),
    (rowSize_floor hn hL j).trans_eq he.symm,he,hu⟩
  rw [rowRadius,Nat.cast_mul]
  exact le_mul_of_one_le_right (Nat.cast_nonneg _) (by
    exact_mod_cast (one_le_pow₀ (by norm_num : (1 : ℕ) ≤ 2) (n := j)))

end FPP3
