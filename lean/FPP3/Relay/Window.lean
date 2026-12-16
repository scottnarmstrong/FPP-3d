module

public import FPP3.Relay.Data
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Subdivision of the row of positions
-/

public section

open MeasureTheory

namespace FPP3

variable {N : ℕ} {a b c d : ℝ}

theorem RelayWindow.sub (w : RelayWindow N a b) (hac : a ≤ c) (hcd : c < d) (hdb : d ≤ b) :
    RelayWindow N c d := ⟨w.lo.trans hac, hcd, hdb.trans w.hi⟩

theorem RelayWindow.hasCell (w : RelayWindow N a b) (h : 2 ≤ b - a) :
    ∃ j : Fin N, a ≤ j.val ∧ (j.val : ℝ) + 1 ≤ b := by
  have hc : (⌈a⌉₊ : ℝ) + 1 ≤ b := by linarith [Nat.ceil_lt_add_one w.lo]
  have hn : (⌈a⌉₊ : ℝ) < N := by linarith [w.hi]
  exact ⟨⟨⌈a⌉₊, Nat.cast_lt.mp hn⟩, Nat.le_ceil _, hc⟩

/-- Last cell whose left endpoint precedes the right endpoint of the interval. -/
theorem RelayWindow.lastCell (w : RelayWindow N a b) :
    ∃ j : Fin N, (j.val : ℝ) < b ∧ ∀ i : Fin N, (i.val : ℝ) < b → i ≤ j := by
  have h : 0 < ⌈b⌉₊ := Nat.ceil_pos.mpr (w.lo.trans_lt w.lt)
  have he : ⌈b⌉₊ - 1 < ⌈b⌉₊ := Nat.sub_lt h Nat.one_pos
  refine ⟨⟨_, he.trans_le (Nat.ceil_le.mpr w.hi)⟩, Nat.lt_ceil.mp he, ?_⟩
  intro i hi
  exact Nat.le_sub_one_of_lt (Nat.lt_ceil.mpr hi)

theorem relayLength_nonneg (a b : ℝ) (j : Fin N) : 0 ≤ relayLength a b j :=
  le_max_left _ _

theorem relayLength_pos (hab : a < b) (j : Fin N) :
    0 < relayLength a b j ↔ (j.val : ℝ) < b ∧ a < (j.val : ℝ) + 1 := by
  simp [relayLength, lt_min_iff, max_lt_iff, hab]

theorem relayLength_full (j : Fin N) : relayLength 0 N j = 1 := by
  have h : (j.val : ℝ) + 1 ≤ N := by exact_mod_cast j.isLt
  rw [relayLength, min_eq_right h, max_eq_right (Nat.cast_nonneg _), add_sub_cancel_left,
    max_eq_right zero_le_one]

theorem relayLength_diff (hab : a ≤ b) (j : Fin N) :
    relayLength a b j =
      (min b ((j.val : ℝ) + 1) - min b j.val) -
      (min a ((j.val : ℝ) + 1) - min a j.val) := by
  unfold relayLength
  let x := (j.val : ℝ)
  have hx : x ≤ x + 1 := le_add_of_nonneg_right zero_le_one
  rcases le_total b x with hb | hb
  · rw [min_eq_left (hb.trans hx), min_eq_left hb, min_eq_left ((hab.trans hb).trans hx),
      min_eq_left (hab.trans hb), max_eq_right (hab.trans hb), max_eq_left (sub_nonpos.mpr hb)]
    ring
  rw [min_eq_right hb]
  rcases le_total a x with ha | ha
  · rw [max_eq_right ha, min_eq_left (ha.trans hx), min_eq_left ha,
      max_eq_right (sub_nonneg.mpr (le_min hb hx))]
    ring
  rw [max_eq_left ha, min_eq_right ha]
  rcases le_total a (x + 1) with hi | hi
  · rw [min_eq_left hi, max_eq_right (sub_nonneg.mpr (le_min hab hi))]
    ring
  rw [min_eq_right hi, min_eq_right (hi.trans hab), max_eq_left (sub_nonpos.mpr hi)]
  ring

theorem relayLength_add (hab : a ≤ b) (hbc : b ≤ c) (j : Fin N) :
    relayLength a b j + relayLength b c j = relayLength a c j := by
  rw [relayLength_diff hab, relayLength_diff hbc, relayLength_diff (hab.trans hbc)]
  ring

theorem sum_relayLength (w : RelayWindow N a b) :
    ∑ j : Fin N, relayLength a b j = b - a := by
  have hsum (x : ℝ) (hx : 0 ≤ x) (h : x ≤ N) :
      ∑ j : Fin N, (min x ((j.val : ℝ) + 1) - min x j.val) = x := by
    let f : ℕ → ℝ := fun i => min x (i : ℝ)
    have ht := (Fin.sum_univ_eq_sum_range (fun i => f (i + 1) - f i) N).trans
      (Finset.sum_range_sub f N)
    simpa only [f, Nat.cast_add, Nat.cast_one, Nat.cast_zero, min_eq_left h,
      min_eq_right hx, sub_zero] using ht
  simp_rw [relayLength_diff w.lt.le]
  rw [Finset.sum_sub_distrib, hsum b (w.lo.trans w.lt.le) w.hi,
    hsum a w.lo (w.lt.le.trans w.hi)]

end FPP3
