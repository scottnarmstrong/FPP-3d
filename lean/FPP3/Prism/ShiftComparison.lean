module

public import FPP3.Prism.Plane
public import FPP3.Prism.RowAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing bounded tests across a shift of the interval

Truncating the right charge at the bound for the tests makes
the boundary term independent of any estimate for either charge.
-/

public section

open Finset
open scoped BigOperators

namespace FPP3

theorem bounded_shift_sum {X Y R S : ℕ → ℝ} {M : ℝ} {N m : ℕ}
    (hX : ∀ i, 0 ≤ X i ∧ X i ≤ M) (hY : ∀ i, 0 ≤ Y i ∧ Y i ≤ M)
    (hR : ∀ i, 0 ≤ R i) (hS : ∀ i, 0 ≤ S i)
    (h : ∀ i ∈ range N, |X i - Y (m+i)| ≤ R i + S (m+i)) :
    |(∑ i ∈ range N, X i) - (∑ i ∈ range N, Y i)| ≤
      (∑ i ∈ range N, R i) + (∑ i ∈ range N, S i) + 2*m*M := by
  let Z := fun i => min (S i) M
  have hM := (hX 0).1.trans (hX 0).2
  have he (i) (hi : i ∈ range N) : |X i - Y (m+i)| ≤ R i + Z (m+i) := by
    have hu : |X i - Y (m+i)| ≤ M := abs_le.mpr
      ⟨by linarith only [(hX i).1,(hY (m+i)).2],by linarith only [(hX i).2,(hY (m+i)).1]⟩
    rw [show R i + Z (m+i) = min (R i + S (m+i)) (R i + M) from add_min _ _ _]
    exact le_min (h i hi) (hu.trans (le_add_of_nonneg_left (hR i)))
  have hy := sum_shift_bound (f := Y) (N := N) (s := m) (fun i _ => hY i)
  have hz := sum_shift_bound (f := Z) (N := N) (s := m) (B := M)
    (fun i _ => ⟨le_min (hS i) hM,min_le_right _ _⟩)
  have ht : (∑ i ∈ range N, Z i) ≤ ∑ i ∈ range N, S i :=
    sum_le_sum fun _ _ => min_le_left _ _
  refine (abs_sub_le _ (∑ i ∈ range N, Y (m+i)) _).trans ?_
  rw [← sum_sub_distrib]
  refine (add_le_add ((abs_sum_le_sum_abs _ _).trans (sum_le_sum he)) hy).trans ?_
  rw [sum_add_distrib]
  linarith only [(abs_le.mp hz).2,ht]

theorem bounded_shift_average {X Y R S : ℕ → ℝ} {M d : ℝ} {N m : ℕ}
    (hX : ∀ i, 0 ≤ X i ∧ X i ≤ M) (hY : ∀ i, 0 ≤ Y i ∧ Y i ≤ M)
    (hR : ∀ i, 0 ≤ R i) (hS : ∀ i, 0 ≤ S i)
    (h : ∀ i ∈ range N, |X i - Y (m+i)| ≤ R i + S (m+i))
    (hd : (m : ℝ)/N ≤ d) :
    |(𝔼 i ∈ range N, X i) - (𝔼 i ∈ range N, Y i)| ≤
      (𝔼 i ∈ range N, R i) + (𝔼 i ∈ range N, S i) + 2*d*M := by
  have hM := (hX 0).1.trans (hX 0).2
  simp only [expect_eq_sum_div_card,card_range]
  rw [← sub_div,abs_div,abs_of_nonneg (a := (N : ℝ)) (Nat.cast_nonneg N)]
  refine (div_le_div_of_nonneg_right (bounded_shift_sum hX hY hR hS h)
    (Nat.cast_nonneg N)).trans ?_
  rw [add_div,add_div]
  refine add_le_add le_rfl ?_
  rw [mul_div_right_comm,mul_div_assoc]
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hd (by norm_num)) hM

end FPP3
