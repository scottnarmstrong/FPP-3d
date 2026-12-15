module

public import FPP3.Prism.ArrayEntries
public import FPP3.Prism.ArrayBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The normalized mean error summed through the terminal row
-/

public section

open Real Finset Set
open scoped BigOperators

namespace FPP3

variable {n X Y Z D M L P R S E η θ ξ : ℝ} {m d j k J : ℕ}
variable {Q : ℝ} {x : ℕ × ℕ × ℕ}

theorem entryRatio_nonneg (hQ : 0 < Q) (n : ℝ) (x : ℕ × ℕ × ℕ) :
    0 ≤ (rowSize n x.2.2 / Q) :=
  div_nonneg (rowSize_pos _ _).le hQ.le

theorem entryRatio_le (hQ : 0 < Q) (hS : rowSize n J ≤ Q) (hx : x ∈ arrayEntries n J) :
    (rowSize n x.2.2 / Q) ≤ 1 :=
  (div_le_one hQ).mpr ((rowSize_mono n
    (Nat.le_of_lt_succ (Finset.mem_range.mp (mem_arrayEntries.mp hx).2.2))).trans hS)

theorem entryRatio_sum (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hQ : 0 < Q) (hS : rowSize n J ≤ Q) :
    (∑ x ∈ arrayEntries n J, (rowSize n x.2.2 / Q)) ≤ arrayVolume n * 4 := by
  rw [sum_arrayEntries_eq hn hK]
  simp only [rowAverage_const hn hK]
  refine mul_le_mul_of_nonneg_left ?_ (arrayVolume_nonneg n)
  rw [← Finset.sum_div,div_le_iff₀ hQ,Finset.sum_range_succ]
  linarith only [rowSize_sum n J,hS]

theorem entryMean_sum (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hQ : 0 < Q) (hS : rowSize n J ≤ Q) (X : ℝ) :
    (∑ x ∈ arrayEntries n J, (X * (rowSize n x.2.2 / Q))^2) ≤ arrayVolume n * (4*X^2) := by
  refine le_trans (Finset.sum_le_sum (fun x hx =>
    show (X * (rowSize n x.2.2 / Q))^2 ≤ X^2 * (rowSize n x.2.2 / Q) by
      rw [mul_pow,sq (rowSize n x.2.2 / Q)]
      exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_left (entryRatio_nonneg hQ n x)
        (entryRatio_le hQ hS hx)) (sq_nonneg _))) ?_
  rw [← Finset.mul_sum]
  exact (mul_le_mul_of_nonneg_left (entryRatio_sum hn hK hQ hS) (sq_nonneg X)).trans_eq (by ring)

end FPP3
