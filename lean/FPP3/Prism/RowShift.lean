module

public import FPP3.Prism.ShiftComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneously moving a row of bounded tests

The displacement can depend on the exposure level.
-/

public section

open Finset
open scoped BigOperators

namespace FPP3

theorem rowAverage_shift {X Y R S : ℕ → ℕ → ℝ} {M d n : ℝ} {m : ℕ → ℕ}
    (hK : 20 ≤ scaleCount n)
    (hX : ∀ i k, 0 ≤ X i k ∧ X i k ≤ M) (hY : ∀ i k, 0 ≤ Y i k ∧ Y i k ≤ M)
    (hR : ∀ i k, 0 ≤ R i k) (hS : ∀ i k, 0 ≤ S i k)
    (h : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, |X i k - Y (m k+i) k| ≤ R i k + S (m k+i) k)
    (hd : ∀ k ∈ exposureLevels n, (m k : ℝ)/(planeIndices n).card ≤ d) :
    |rowAverage n X - rowAverage n Y| ≤ rowAverage n R + rowAverage n S + 2*d*M := by
  have he (k) (hk : k ∈ exposureLevels n) :
      |(𝔼 i ∈ planeIndices n, X i k) - (𝔼 i ∈ planeIndices n, Y i k)| ≤
        (𝔼 i ∈ planeIndices n, R i k) + (𝔼 i ∈ planeIndices n, S i k) + 2*d*M := by
    have hh := hd k hk
    rw [planeIndices,card_range] at hh
    exact bounded_shift_average (X := fun i => X i k) (Y := fun i => Y i k)
      (R := fun i => R i k) (S := fun i => S i k)
      (fun i => hX i k) (fun i => hY i k) (fun i => hR i k) (fun i => hS i k)
      (fun i hi => h i hi k hk) hh
  unfold rowAverage
  rw [← expect_sub_distrib]
  refine ((abs_expect_le _ _).trans (expect_le_expect he)).trans_eq ?_
  rw [expect_add_distrib,expect_add_distrib,expect_const (exposureLevels_nonempty hK)]

end FPP3
