module

public import FPP3.Prism.RowAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Information cost per exposure level
-/

@[expose] public section

open Finset Real
open scoped BigOperators

namespace FPP3

noncomputable def rowTilt (n B : ℝ) : ℝ :=
  √(log B / (scaleCount n : ℝ))

variable {n B : ℝ}

theorem rowTilt_pos (hK : 20 ≤ scaleCount n) (hB : 1 ≤ log B) : 0 < rowTilt n B := by
  have hk : 0 < scaleCount n := by omega
  have hb : 0 < log B := zero_lt_one.trans_le hB
  unfold rowTilt
  positivity

theorem row_average_error (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hB : 1 ≤ log B)
    {F G : ℕ → ℕ → ℝ} {J : ℕ → ℝ} {L : ℝ} (hL : 0 ≤ L)
    (hJ : (∑ i ∈ planeIndices n, J i) ≤ (planeIndices n).card * (12 + 1600 * log B))
    (h : ∀ i ∈ planeIndices n, (∑ k ∈ exposureLevels n, |F i k - G i k|) ≤
      8 * J i / rowTilt n B + scaleCount n * (L * rowTilt n B)) :
    |rowAverage n F - rowAverage n G| ≤ 20 * (13000 + L) * rowTilt n B := by
  let K := (scaleCount n : ℝ)
  let N := ((planeIndices n).card : ℝ)
  let M := ((exposureLevels n).card : ℝ)
  let t := rowTilt n B
  have ht := rowTilt_pos hK hB
  have hk : 0 < scaleCount n := by omega
  have hk' : 0 < K := Nat.cast_pos.mpr hk
  have hkM : K ≤ 20 * M := by unfold K M; exact_mod_cast (exposureLevels_card hK).1
  have hN : 0 < N := by unfold N; linarith [planeIndices_lower hn]
  have hM : 0 < M := by linarith only [hk',hkM]
  have hlog : log B = K * t ^ 2 := by
    change log B = K * (√(log B / K)) ^ 2
    rw [sq_sqrt (div_nonneg (by linarith) hk'.le),mul_div_cancel₀ _ hk'.ne']
  have hu : (∑ i ∈ planeIndices n, J i) ≤ N * (1612 * log B) :=
    hJ.trans (mul_le_mul_of_nonneg_left (by linarith) hN.le)
  rw [← rowAverage_sub]
  refine (rowAverage_abs _ _).trans ?_
  unfold rowAverage
  rw [expect_comm]
  simp_rw [expect_eq_sum_div_card,← sum_div]
  refine (div_le_iff₀ hN).mpr ((div_le_iff₀ hM).mpr ?_)
  refine (sum_le_sum h).trans ?_
  rw [sum_add_distrib,← sum_div,← mul_sum,sum_const,nsmul_eq_mul]
  change 8 * _ / t + N * (K * (L * t)) ≤ 20 * (13000 + L) * t * N * M
  refine (add_le_add (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left hu (by norm_num : (0 : ℝ) ≤ 8)) ht.le) le_rfl).trans ?_
  rw [hlog]
  have h' : 0 < t := ht
  calc
    _ = N * (12896 + L) * t * K := by field_simp; ring
    _ ≤ N * (13000 + L) * t * (20 * M) := by
      exact mul_le_mul (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (by linarith) hN.le) h'.le) hkM hk'.le (by positivity)
    _ = _ := by ring

end FPP3
