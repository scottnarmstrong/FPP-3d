module

public import FPP3.Slots.Tags
public import FPP3.Windows.Events
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recovering an ordinal from the earlier retained windows
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {M N : ℕ} {s s' : Finset (Fin M)} {w v : Fin M} {j k : Fin N}

def SlotPlace (s : Finset (Fin M)) (j : Fin N) (w : Fin M) : Prop :=
  w ∈ s ∧ (s.filter (· < w)).card = j.val

theorem slotPlace_exists (hs : N ≤ s.card) (j : Fin N) : ∃ w, SlotPlace s j w := by
  let e := s.orderEmbOfFin rfl
  let i : Fin s.card := ⟨j.val,j.isLt.trans_le hs⟩
  refine ⟨e i,s.orderEmbOfFin_mem rfl i,?_⟩
  have he : (Finset.univ.map e.toEmbedding) = s := s.map_orderEmbOfFin_univ rfl
  have hf : (s.filter (· < e i)) = (Finset.Iio i).map e.toEmbedding := by
    conv_lhs => arg 2; rw [← he]
    rw [Finset.filter_map]
    congr 1
    ext x
    simp
  rw [hf,Finset.card_map,Fin.card_Iio]

theorem SlotPlace.strict (h : SlotPlace s j w) (h' : SlotPlace s k v) (hw : w < v) : j < k := by
  rw [Fin.lt_def,← h.2,← h'.2]
  apply Finset.card_lt_card
  refine ⟨fun i hi => ?_,fun hn => ?_⟩
  · obtain ⟨hm,hl⟩ := Finset.mem_filter.mp hi
    exact Finset.mem_filter.mpr ⟨hm,hl.trans hw⟩
  exact lt_irrefl w (Finset.mem_filter.mp (hn (Finset.mem_filter.mpr ⟨h.1,hw⟩))).2

theorem SlotPlace.ord (h : SlotPlace s j w) (h' : SlotPlace s' k w)
    (he : ∀ u < w, u ∈ s ↔ u ∈ s') : j = k := by
  have hh : s.filter (· < w) = s'.filter (· < w) := by
    ext u
    by_cases hu : u < w
    · simp [hu,he u hu]
    simp [hu]
  exact Fin.ext ((h.2.symm.trans (congrArg Finset.card hh)).trans h'.2)

theorem SlotPlace.unique (h : SlotPlace s j w) (h' : SlotPlace s j v) : w = v :=
  le_antisymm (not_lt.mp fun hl => lt_irrefl _ (h'.strict h hl))
    (not_lt.mp fun hl => lt_irrefl _ (h.strict h' hl))

theorem SlotPlace.lt (h : SlotPlace s j w) (h' : SlotPlace s k v) (hl : j < k) : w < v := by
  rcases lt_trichotomy w v with hh|rfl|hh
  · exact hh
  · exact (hl.ne (h.ord h' fun _ _ => Iff.rfl)).elim
  exact (hl.not_ge (h'.strict h hh).le).elim

theorem SlotPlace.transfer (h : SlotPlace s j w)
    (he : ∀ u ≤ w, u ∈ s ↔ u ∈ s') : SlotPlace s' j w := by
  refine ⟨(he w le_rfl).mp h.1,?_⟩
  rw [← h.2]
  congr 1
  ext u
  by_cases hu : u < w
  · simp [hu,he u hu.le]
  simp [hu]

end FPP3
