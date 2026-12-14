module

public import FPP3.Prism.RowScales
public import FPP3.Prism.FirstRange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dyadic radii with a common normalization on each row

The first row has index zero. Adding the first depth index
puts the scale at one. Subsequent doublings reach the last
scale below the terminal cutoff.
-/

@[expose] public section

open Real

namespace FPP3

noncomputable def rowRadius (n : ℝ) (j k : ℕ) : ℕ := firstRadius n k * 2^j

noncomputable def rowSize (n : ℝ) (j : ℕ) : ℝ :=
  √((2 : ℝ)^j / (2 : ℝ)^firstDepthIndex n)

noncomputable def lastRow (n B η : ℝ) : ℕ :=
  firstDepthIndex n + scaleCount ((η * B^1100)^2)

variable {n B η : ℝ} {j k : ℕ}

theorem rowRadius_zero (n : ℝ) : rowRadius n 0 = firstRadius n := by
  ext k
  simp [rowRadius]

theorem rowRadius_succ (n : ℝ) (j k : ℕ) :
    (rowRadius n (j+1) k : ℝ) = 2 * rowRadius n j k := by
  unfold rowRadius
  push_cast
  ring

theorem rowSize_eq (h : firstDepthIndex n ≤ k) (j : ℕ) :
    √(exposureVariance k * (rowRadius n j k : ℝ)) = rowSize n j := by
  rw [rowRadius,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,← mul_assoc,first_level_product h]
  rw [rowSize,div_mul_eq_mul_div,one_mul]

theorem rowSize_pos (n : ℝ) (j : ℕ) : 0 < rowSize n j := by
  unfold rowSize
  positivity

theorem rowSize_succ (n : ℝ) (j : ℕ) : rowSize n (j+1) = √2 * rowSize n j := by
  rw [rowSize,rowSize,pow_succ',mul_div_assoc,sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)]

theorem rowSize_mono (n : ℝ) : Monotone (rowSize n) := by
  intro i j h
  exact sqrt_le_sqrt (div_le_div_of_nonneg_right
    (pow_le_pow_right₀ (by norm_num) h) (by positivity))

theorem lastRow_ratio (hB : 1 ≤ B) (hη : 1 ≤ η * B^1100) :
    η/2 ≤ rowSize n (lastRow n B η) / B^1100 ∧ rowSize n (lastRow n B η) / B^1100 ≤ η := by
  let T := η * B^1100
  have ht : 1 ≤ T := hη
  have hp := zero_lt_one.trans_le ht
  have hb := zero_lt_one.trans_le hB
  have he : rowSize n (lastRow n B η) = √((2 : ℝ)^scaleCount (T^2)) := by
    rw [rowSize,lastRow,pow_add,mul_div_cancel_left₀ _ (by positivity)]
  obtain ⟨hl,hu⟩ := scaleCount_dyadic (one_le_pow₀ (n := 2) ht)
  rw [pow_succ (2 : ℝ) (scaleCount (T^2))] at hu
  rw [he,le_div_iff₀ (by positivity : 0 < B^1100),div_le_iff₀ (by positivity : 0 < B^1100),
    div_mul_eq_mul_div]
  refine ⟨?_,(sqrt_le_sqrt hl).trans_eq (sqrt_sq hp.le)⟩
  change T/2 ≤ _
  rw [le_sqrt (by positivity) (by positivity)]
  linarith only [hu,sq_nonneg T]

end FPP3
