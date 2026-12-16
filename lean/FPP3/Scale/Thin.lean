module

public import FPP3.Slots.MovesWeight
import Mathlib.Data.Finset.Sort
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Restricting the marked positions to a subsequence
-/

@[expose] public section

open MeasureTheory Set Filter

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {N l h : ℕ} {u : CutList P N ι} {U V : Set Ω} {H p : ℝ} (d : CutMoves u)

/-- Keep the moves at a strictly increasing subsequence, with their original
labels and cut information. -/
def CutMoves.thin (e : Fin l → Fin N) (he : StrictMono e) : CutMoves (u.thin e he) where
  live j := d.live (e j)
  meas j := d.meas (e j)
  move j := d.move (e j)
  borel j := d.borel (e j)
  source := d.source
  target := d.target
  preserve := fun h => d.preserve (he.injective.ne h)
  later := fun h => d.later (he h)
  before := fun h => d.before (he h)

theorem CutMoves.thin_capacity (e : Fin l → Fin N) (he : StrictMono e) (hp : d.capacity p) :
    (d.thin e he).capacity p := fun j => hp (e j)

theorem CutMoves.thin_ready (e : Fin l → Fin N) (he : StrictMono e) :
    d.ready 0 N ⊆ (d.thin e he).ready 0 l := by
  intro x hx
  obtain ⟨hu, hr⟩ := d.ready_iff.mp hx
  exact (d.thin e he).ready_iff.mpr ⟨hu, fun j _ _ => hr (e j)
    (Nat.cast_lt.mpr (e j).isLt) (by positivity)⟩

theorem CutMoves.thin_sends (e : Fin l → Fin N) (he : StrictMono e) (hs : d.sends 0 N h U V) :
    (d.thin e he).sends 0 l h U V := by
  obtain ⟨D, hm, hd, hc⟩ := hs
  refine ⟨D, hm, hd, fun x hx y hy hu hg hw => hc x hx y hy hu hg (hw.mono ?_)⟩
  rintro a b ⟨j, _, _, h⟩
  exact ⟨e j, Nat.cast_nonneg _, by exact_mod_cast (e j).isLt, h⟩

variable [Fintype ι] [IsProbabilityMeasure P]

theorem CutList.thin_half (u : CutList P N ι) (hH : 0 < H)
    (hc : 2 * (Fintype.card ι : ℝ) ≤ N * H) :
    ∃ (l : ℕ) (e : Fin l → Fin N) (he : StrictMono e),
      (N : ℝ) ≤ 2 * l ∧ ∀ j, (u.thin e he).capacity j ≤ H := by
  let S := Finset.univ.filter fun j => u.capacity j ≤ H
  have h (j : Fin N) : H ≤ u.capacity j + H * (if u.capacity j ≤ H then (1 : ℝ) else 0) := by
    split
    · rw [mul_one]
      exact le_add_of_nonneg_left (u.capacity_nonneg j)
    · rw [mul_zero, add_zero]
      exact le_of_not_ge ‹_›
  have hs := Finset.sum_le_sum (s := Finset.univ) fun j _ => h j
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, Finset.card_univ, Fintype.card_fin,
    ← Finset.mul_sum, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_one] at hs
  change (N : ℝ) * H ≤ (∑ j, u.capacity j) + H * S.card at hs
  let e := S.orderEmbOfFin rfl
  refine ⟨S.card, e, e.strictMono, ?_, ?_⟩
  · apply (mul_le_mul_iff_right₀ hH).mp
    linarith only [hs, hc, u.total_capacity]
  · exact fun j => (Finset.mem_filter.mp (S.orderEmbOfFin_mem rfl j)).2

end FPP3
