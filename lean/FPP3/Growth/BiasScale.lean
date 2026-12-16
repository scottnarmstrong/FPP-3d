module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A single fixed multiple for the error in the mean

Take the number of segments to be a cube so that the upper power
one third becomes a linear factor. The integer can be chosen before
fixing the model or the distance.
-/

public section

open Real

namespace FPP3

variable {c K L Q A m : ℝ} {k : ℕ}

theorem bias_scales (hc : 0 < c) (K : ℝ) :
    ∃ (k : ℕ) (L : ℝ), 0 < k ∧ 0 < L ∧ 192 ≤ L*c^2 ∧
      16*L^2 ≤ (k:ℝ)*c^2 ∧ K*(k:ℝ)^((1:ℝ)/3)*√2 ≤ L*c := by
  let D := max 1 (K*√2/c)
  have hD : 1 ≤ D := le_max_left _ _
  have hD₀ := zero_lt_one.trans_le hD
  obtain ⟨l,hl⟩ := exists_nat_gt (192*D^2/c^2)
  have hl' : 0 < (l:ℝ) := lt_trans (by positivity) hl
  have ht := (div_lt_iff₀ (by positivity)).mp hl
  refine ⟨l^3,D*l,by exact_mod_cast (show 0 < (l:ℝ)^3 by positivity),by positivity,?_,?_,?_⟩
  · have hh : 1 ≤ D^2 := one_le_pow₀ hD
    exact le_trans (by linarith only [hh]) (ht.le.trans
      (mul_le_mul_of_nonneg_right (le_mul_of_one_le_left hl'.le hD) (sq_nonneg _)))
  · rw [Nat.cast_pow]
    nlinarith only [mul_le_mul_of_nonneg_right
      (show 16*D^2 ≤ (l:ℝ)*c^2 by linarith only [ht,sq_nonneg D]) (sq_nonneg (l:ℝ))]
  have hh : K * √2 ≤ D * c := (div_le_iff₀ hc).mp (le_max_right _ _)
  rw [Nat.cast_pow, ← Real.rpow_natCast_mul hl'.le]
  norm_num
  linarith only [mul_le_mul_of_nonneg_right hh hl'.le]

theorem bias_from_quadratic (hc : 0 < c) (hQ : 0 < Q) (hA : c * Q ≤ A)
    (hk : 0 < k) (hL : 0 < L) (hl : 192 ≤ L*c^2) (hk' : 16*L^2 ≤ (k:ℝ)*c^2)
    (h : A^2/4 ≤ (L*Q)^2/(k:ℝ) + (L*Q)*m + 12*Q^3/(L*Q)) :
    c^2/(8*L)*Q ≤ m := by
  have h₁ : (L*Q)^2/(k:ℝ) ≤ (c*Q)^2/16 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right hk' (sq_nonneg Q)]
  have h₂ : 12*Q^3/(L*Q) ≤ (c*Q)^2/16 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right hl (by positivity : 0 ≤ Q^3)]
  have h₃ := pow_le_pow_left₀ (mul_pos hc hQ).le hA 2
  rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
  apply (mul_le_mul_iff_left₀ hQ).mp
  linarith only [h,h₁,h₂,h₃]

end FPP3
