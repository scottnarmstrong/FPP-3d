module

public import FPP3.Prism.PlaneRange
public import FPP3.Prism.FirstDyadic
public import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform averages over the crossing planes and exposure levels
-/

@[expose] public section

open Finset Real
open scoped BigOperators

namespace FPP3

noncomputable def rowAverage (n : ℝ) (F : ℕ → ℕ → ℝ) : ℝ :=
  𝔼 k ∈ exposureLevels n, 𝔼 i ∈ planeIndices n, F i k

variable {n : ℝ} {F G : ℕ → ℕ → ℝ}

theorem planeIndices_lower (hn : 100 ≤ n) : n ≤ 8 * (planeIndices n).card := by
  rw [planeIndices, card_range]
  obtain ⟨_,hu,hl,_⟩ := plane_range_bounds hn
  linarith

theorem planeIndices_nonempty (hn : 100 ≤ n) : (planeIndices n).Nonempty := by
  rw [← card_pos]
  exact_mod_cast (show (0 : ℝ) < (planeIndices n).card by linarith [planeIndices_lower hn])

theorem exposureLevels_nonempty (hK : 20 ≤ scaleCount n) : (exposureLevels n).Nonempty := by
  rw [← card_pos]
  have h := (exposureLevels_card hK).1
  omega

theorem exposureLevels_range (hK : 20 ≤ scaleCount n) :
    exposureLevels n ⊆ range (scaleCount n) := by
  intro k hk
  have hh := (mem_exposureLevels.mp hk).2
  rw [mem_range]
  omega

theorem rowAverage_const (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (x : ℝ) :
    rowAverage n (fun _ _ => x) = x := by
  simp only [rowAverage,expect_const (planeIndices_nonempty hn),expect_const (exposureLevels_nonempty hK)]

theorem rowAverage_mono
    (h : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, F i k ≤ G i k) :
    rowAverage n F ≤ rowAverage n G :=
  expect_le_expect fun k hk => expect_le_expect fun i hi => h i hi k hk

theorem rowAverage_nonneg (h : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, 0 ≤ F i k) :
    0 ≤ rowAverage n F :=
  expect_nonneg fun k hk => expect_nonneg fun i hi => h i hi k hk

theorem rowAverage_add (n : ℝ) (F G : ℕ → ℕ → ℝ) :
    rowAverage n (fun i k => F i k + G i k) = rowAverage n F + rowAverage n G := by
  simp only [rowAverage,expect_add_distrib]

theorem rowAverage_sub (n : ℝ) (F G : ℕ → ℕ → ℝ) :
    rowAverage n (fun i k => F i k - G i k) = rowAverage n F - rowAverage n G := by
  simp only [rowAverage,expect_sub_distrib]

theorem rowAverage_mul (n x : ℝ) (F : ℕ → ℕ → ℝ) :
    rowAverage n (fun i k => x * F i k) = x * rowAverage n F := by
  simp only [rowAverage,mul_expect]

theorem rowAverage_abs (n : ℝ) (F : ℕ → ℕ → ℝ) :
    |rowAverage n F| ≤ rowAverage n (fun i k => |F i k|) :=
  (abs_expect_le _ _).trans (expect_le_expect fun _ _ => abs_expect_le _ _)

theorem rowAverage_sq (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (F : ℕ → ℕ → ℝ) :
    rowAverage n F ^ 2 ≤ rowAverage n (fun i k => F i k ^ 2) := by
  let m := rowAverage n F
  have h : rowAverage n (fun i k => 2 * m * F i k - m ^ 2) ≤
      rowAverage n (fun i k => F i k ^ 2) := by
    refine rowAverage_mono fun i _ k _ => ?_
    linarith only [sq_nonneg (F i k - m)]
  rw [rowAverage_sub,rowAverage_mul,rowAverage_const hn hK] at h
  unfold m at h
  linarith

end FPP3
