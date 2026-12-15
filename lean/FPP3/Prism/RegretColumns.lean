module

public import FPP3.Prism.FractionShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing row averages and the three error terms
-/

public section

open Real Finset Set
open scoped BigOperators

namespace FPP3

variable {J : ℕ} {n a b c D E L K : ℝ} {F X Y Z : ℕ → ℕ → ℕ → ℝ}

theorem sum_rowAverage_eq (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (J : ℕ) (F : ℕ → ℕ → ℕ → ℝ) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), F i k j) =
      ((planeIndices n).card:ℝ) * ((exposureLevels n).card:ℝ) * (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k => F i k j)) := by
  have hp : 0 < ((planeIndices n).card:ℝ) := Nat.cast_pos.mpr (planeIndices_nonempty hn).card_pos
  have hk : 0 < ((exposureLevels n).card:ℝ) := Nat.cast_pos.mpr (exposureLevels_nonempty hK).card_pos
  rw [Finset.sum_comm]
  simp only [rowAverage,Finset.expect_eq_sum_div_card,← Finset.sum_div]
  rw [Finset.sum_comm (s := Finset.range (J+1))]
  have he (k : ℕ) : (∑ j ∈ Finset.range (J+1), ∑ i ∈ planeIndices n, F i k j) =
      ∑ i ∈ planeIndices n, ∑ j ∈ Finset.range (J+1), F i k j := Finset.sum_comm
  simp_rw [he]
  field_simp

theorem sum_plane_bounds (h : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1),
    (𝔼 i ∈ planeIndices n, F i k j) ≤ a) (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), F i k j) ≤
      ((planeIndices n).card:ℝ) * ((exposureLevels n).card:ℝ) * (((J:ℝ)+1)*a) := by
  rw [sum_rowAverage_eq hn hK]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  have he (j : ℕ) (hj : j ∈ Finset.range (J+1)) :
      rowAverage n (fun i k => F i k j) ≤ a := by
    refine le_trans (Finset.expect_le_expect (s := exposureLevels n)
      (fun k hk => h k hk j hj)) ?_
    exact le_of_eq (Finset.expect_const (exposureLevels_nonempty hK) a)
  simpa only [Finset.sum_const,Finset.card_range,nsmul_eq_mul,Nat.cast_add,Nat.cast_one] using
    Finset.sum_le_sum he

theorem sum_rowAverage_bound (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (hf : (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), F i k j)/2 ≤
      (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), X i k j) + (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), Y i k j) +
      (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), Z i k j))
    (hx : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), (𝔼 i ∈ planeIndices n, X i k j) ≤ a)
    (hy : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), (𝔼 i ∈ planeIndices n, Y i k j) ≤ 3*a)
    (hz : (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), Z i k j) ≤ ((planeIndices n).card:ℝ) * D) :
    (∑ j ∈ Finset.range (J+1), rowAverage n (fun i k => F i k j)) ≤ 8*((J:ℝ)+1)*a + 2*D/((exposureLevels n).card:ℝ) := by
  have hp : 0 < ((planeIndices n).card:ℝ) := Nat.cast_pos.mpr (planeIndices_nonempty hn).card_pos
  have hk : 0 < ((exposureLevels n).card:ℝ) := Nat.cast_pos.mpr (exposureLevels_nonempty hK).card_pos
  rw [sum_rowAverage_eq hn hK] at hf
  have hh := hf.trans (add_le_add (add_le_add (sum_plane_bounds hx hn hK)
    (sum_plane_bounds hy hn hK)) hz)
  apply le_of_mul_le_mul_left _ (mul_pos hp hk)
  rw [mul_add,mul_assoc ((planeIndices n).card:ℝ) ((exposureLevels n).card:ℝ) (2*D/((exposureLevels n).card:ℝ)),mul_div_cancel₀ _ hk.ne']
  linarith only [hh]

end FPP3
