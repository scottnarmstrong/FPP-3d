module

public import FPP3.Slots.Invariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lifting a change across a fresh continuation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M N : ℕ} {i l w v : Fin M} {j k : Fin N} {g : SlotGrid}
    {Z : Finset BraidSpace} {z z' : ↥Z} {X Y : Fin M → RationalField}
variable (r : SlotRow g Z M N)


variable {X' Y' : Fin M → RationalField}

theorem SlotRow.lift (hjk : j < k) (hx : X ∈ r.cell k (l,z)) (hx' : X' ∈ r.cell k (l,z))
    (hu : X ∈ r.useAt j i z') (h : g.shift i X Y)
    (he : ∀ a ≤ l, X a = X' a) (he' : ∀ a ≤ l, Y a = Y' a)
    (ho : ∀ a, l < a → X' a = Y' a) :
    Y' ∈ r.cell k (l,z) ∧ r.move j X' Y' := by
  have hb : r.plan.box i < r.plan.box l := r.box_lt hu.1.2 hx.1.1.2 hjk
  have hi : i < l := lt_of_not_ge fun hn => hb.not_ge (r.plan.mono hn)
  have hu' : X' ∈ r.useAt j i z' :=
    ⟨⟨hx'.1.1.1,SlotPlace.transfer hu.1.2 fun u ha =>
      r.hot_before hx hx' he u (ha.trans_lt hb)⟩,hu.2.1,(r.tag_eq hx hx' he hi z').mp hu.2.2⟩
  have h' : g.shift i X' Y' := by
    refine ⟨?_,?_⟩
    · intro a ha
      rcases le_or_gt a l with hl|hl
      · rw [← he a hl,← he' a hl,h.1 _ ha]
      exact ho a hl
    obtain ⟨h₁,h₂⟩ := r.past_eq hx hx' he hi
    rw [← h₁,← h₂,← he _ hi.le,← he' _ hi.le]
    exact h.2
  exact ⟨r.fixed_cell h' hu.2.1 hx',i,z',hu',h'⟩

variable (ν : Measure RationalField) [IsProbabilityMeasure ν]

theorem SlotRow.before (hjk : j < k) (hm : r.move j X Y) (hx : X ∈ r.cell k (l,z)) :
    Y ∈ r.cell k (l,z) ∧ ∀ T, (blockCut ν l).splice X T ∈ r.cell k (l,z) →
      (blockCut ν l).splice Y T ∈ r.cell k (l,z) ∧
        r.move j ((blockCut ν l).splice X T) ((blockCut ν l).splice Y T) := by
  obtain ⟨i,z',hu,h⟩ := hm
  refine ⟨r.fixed_cell h hu.2.1 hx,fun T ht => r.lift hjk hx ht hu h ?_ ?_ ?_⟩
  · intro a ha
    rw [block_splice,ite_eq_left ha]
  · intro a ha
    rw [block_splice,ite_eq_left ha]
  intro a ha
  rw [block_splice,block_splice,ite_eq_right ha.not_ge,ite_eq_right ha.not_ge]

noncomputable def SlotRow.moves : CutMoves (r.list ν) where
  live := r.live
  meas := r.live_meas
  move := r.move
  borel := r.move_meas
  source := by
    rintro _ _ _ ⟨_,_,hu,_⟩
    exact hu.1.1
  target := by
    rintro _ _ _ ⟨_,_,hu,h⟩
    exact (r.out hu h).1.1
  preserve := r.preserve
  later := by
    rintro j k ⟨l,z⟩ X Y hjk hm hx
    obtain ⟨hh,he⟩ := r.later hjk hm hx
    exact ⟨hh,(block_keeps ν l).mpr he⟩
  before := by
    rintro _ _ ⟨_,_⟩ _ _ h h' hc
    exact r.before ν h h' hc

end FPP3
