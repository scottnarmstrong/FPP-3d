module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Consecutive integer levels from the first third to the midpoint
-/

@[expose] public section

open Finset

namespace FPP3

noncomputable def planeStart (n : ℝ) : ℝ := ⌈n / 3⌉₊

noncomputable def planeCount (n : ℝ) : ℕ := ⌊n / 2⌋₊ + 1 - ⌈n / 3⌉₊

noncomputable def planeIndices (n : ℝ) : Finset ℕ := range (planeCount n)

variable {n B : ℝ}

theorem plane_range_bounds (hn : 100 ≤ n) :
    n / 3 ≤ planeStart n ∧ planeStart n < n / 3 + 1 ∧
    n / 2 < planeStart n + planeCount n ∧
    planeStart n + planeCount n ≤ n / 2 + 1 := by
  have hp : 0 ≤ n := by linarith
  have hu := Nat.ceil_lt_add_one (show 0 ≤ n / 3 by positivity)
  have hl := Nat.lt_floor_add_one (n / 2)
  have h : ⌈n / 3⌉₊ ≤ ⌊n / 2⌋₊ + 1 := by
    refine Nat.ceil_le.mpr ?_
    push_cast
    linarith
  have he : planeStart n + planeCount n = (⌊n / 2⌋₊ : ℝ) + 1 := by
    unfold planeStart planeCount
    rw [Nat.cast_sub h, Nat.cast_add, Nat.cast_one, add_sub_cancel]
  rw [he]
  exact ⟨Nat.le_ceil _, hu, hl, add_le_add (Nat.floor_le (by positivity)) le_rfl⟩

theorem plane_mem (hn : 100 ≤ n) (i : ℕ) (hi : i ∈ planeIndices n) :
    n / 3 ≤ planeStart n + i ∧ planeStart n + i ≤ n / 2 ∧ 2 ≤ planeStart n + i := by
  obtain ⟨hl, _, _, hu⟩ := plane_range_bounds hn
  have hh : (i : ℝ) + 1 ≤ planeCount n := by
    exact_mod_cast Nat.succ_le_iff.mpr (mem_range.mp hi)
  have hp := Nat.cast_nonneg (α := ℝ) i
  exact ⟨by linarith, by linarith, by linarith⟩

theorem plane_margin (hB : 100 ≤ B) (hn : B ^ 800 ≤ n) :
    100 ≤ n ∧ n ≤ B * (planeIndices n).card ∧
    7 * B ^ 4 ≤ planeStart n ∧ planeStart n + planeCount n + 7 * B ^ 4 ≤ n := by
  have hB' : 1 ≤ B := by linarith
  have hp := zero_lt_one.trans_le hB'
  have hn' := hB.trans ((le_self_pow₀ hB' (show 800 ≠ 0 by decide)).trans hn)
  obtain ⟨hl, hu, hw, hr⟩ := plane_range_bounds hn'
  have h : 100 * B ^ 4 ≤ n := by
    refine (mul_le_mul_of_nonneg_right hB (pow_pos hp 4).le).trans ?_
    rw [← pow_succ']
    exact (pow_le_pow_right₀ hB' (by decide)).trans hn
  refine ⟨hn', ?_, by linarith, by linarith⟩
  rw [planeIndices, card_range]
  linarith only [hu, hw, hn',
    mul_le_mul_of_nonneg_right hB (Nat.cast_nonneg (α := ℝ) (planeCount n))]

end FPP3
