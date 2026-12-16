module

public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing the two terms in the counting bound with the input mass
-/

public section

open Real

namespace FPP3

variable {M Q N T H B A P U V : ℝ}

theorem scale_error_lt (hM : 0 < M) (hQ : 0 < Q) (hN : M / Q ^ 42 ≤ N)
    (hH : 0 < H) (hH' : H ≤ Q ^ 50 * M * T)
    (hB : 0 ≤ B) (hB' : B ≤ Q ^ 200 * T ^ 2)
    (hgap : 4 * A ^ 2 * Q ^ 374 * T ^ 3 < M) :
    A * √(H * B) / N < 1 / (2 * Q ^ 20) := by
  have hn := (div_pos hM (pow_pos hQ 42)).trans_le hN
  have hs : (2 * Q ^ 62 * A * √(H * B)) ^ 2 < M ^ 2 := by
    calc
      _ = (2 * Q ^ 62 * A) ^ 2 * (H * B) := by rw [mul_pow, sq_sqrt (mul_nonneg hH.le hB)]
      _ ≤ (2 * Q ^ 62 * A) ^ 2 * ((Q ^ 50 * M * T) * (Q ^ 200 * T ^ 2)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul hH' hB' hB (hH.le.trans hH')) (sq_nonneg _)
      _ = (4 * A ^ 2 * Q ^ 374 * T ^ 3) * M := by ring
      _ < M ^ 2 := by rw [pow_two M]; exact mul_lt_mul_of_pos_right hgap hM
  rw [div_lt_div_iff₀ hn (by positivity), one_mul]
  refine lt_of_lt_of_le ((lt_div_iff₀ (by positivity)).mpr ?_) hN
  have h := lt_of_pow_lt_pow_left₀ 2 hM.le hs
  exact lt_of_eq_of_lt (by ring) h

theorem scale_incompatible (hM : 0 < M) (hQ : 0 < Q) (hp : 0 < P)
    (hu : 1 / Q ^ 20 ≤ U) (hv : V ≤ 1 / M)
    (hN : M / Q ^ 42 ≤ N) (hH : 0 < H) (hH' : H ≤ Q ^ 50 * M * T)
    (hB : 0 ≤ B) (hB' : B ≤ Q ^ 200 * T ^ 2)
    (hp' : 2 * P * Q ^ 20 < M) (ha : 4 * A ^ 2 * Q ^ 374 * T ^ 3 < M)
    (h : U ≤ P * V + A * √(H * B) / N) : False := by
  have he := scale_error_lt hM hQ hN hH hH' hB hB' ha
  have hv' : P * V < 1 / (2 * Q ^ 20) := by
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left hv hp.le) ?_
    rw [mul_one_div, div_lt_div_iff₀ hM (by positivity), one_mul]
    exact lt_of_eq_of_lt (by ring) hp'
  have hu' := (hu.trans h).trans_lt (add_lt_add hv' he)
  rw [div_mul_eq_div_div_swap] at hu'
  linarith only [hu']

end FPP3
