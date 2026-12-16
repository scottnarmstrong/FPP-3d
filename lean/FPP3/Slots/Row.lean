module

public import FPP3.Slots.Position
public import FPP3.Slots.BlockProduct
public import FPP3.Slots.MovesWeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Ordering marked windows by the first active control
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M N : ℕ} {i l w v : Fin M} {j k : Fin N} {g : SlotGrid}
    {Z : Finset BraidSpace} {z z' : ↥Z} {X Y : Fin M → RationalField}

structure SlotRow (g : SlotGrid) (Z : Finset BraidSpace) (M N : ℕ) where
  tags : SlotMarking g Z
  plan : WindowPlan M

variable (r : SlotRow g Z M N)

def SlotRow.domain : Set (Fin M → RationalField) :=
  {X | N ≤ (r.plan.hot r.tags.lit X).card}

def SlotRow.atBox (j : Fin N) (w : Fin M) : Set (Fin M → RationalField) :=
  {X | SlotPlace (r.plan.hot r.tags.lit X) j w}

def SlotRow.first (i : Fin M) : Set (Fin M → RationalField) :=
  {X | i ∈ r.plan.controls r.tags.lit X (r.plan.box i) ∧
    ∀ l ∈ r.plan.controls r.tags.lit X (r.plan.box i), i ≤ l}

def SlotRow.cell (j : Fin N) (p : Fin M × ↥Z) : Set (Fin M → RationalField) :=
  r.domain ∩ r.atBox j (r.plan.box p.1) ∩ r.first p.1 ∩ {X | (r.tags.tag p.2).atStep X p.1}

def SlotRow.live (j : Fin N) : Set (Fin M → RationalField) :=
  r.domain ∩ {X | ∃ w, X ∈ r.atBox j w ∧ r.plan.test r.tags.lit X w}

theorem SlotRow.meas : MeasurableSet r.domain :=
  r.plan.meas_hot_card r.tags.lit_meas N

theorem SlotRow.box_meas (j : Fin N) (w : Fin M) : MeasurableSet (r.atBox j w) :=
  ((measurable_of_countable (fun s : Finset (Fin M) => SlotPlace s j w)).comp
    (r.plan.meas_hot r.tags.lit_meas)).setOf

theorem SlotRow.first_meas (i : Fin M) : MeasurableSet (r.first i) :=
  ((measurable_of_countable (fun s : Finset (Fin M) => i ∈ s ∧ ∀ l ∈ s, i ≤ l)).comp
    (r.plan.meas_controls r.tags.lit_meas (r.plan.box i))).setOf

theorem SlotRow.cell_meas (j : Fin N) (p : Fin M × ↥Z) : MeasurableSet (r.cell j p) :=
  ((r.meas.inter (r.box_meas _ _)).inter (r.first_meas _)).inter
    ((r.tags.tag _).step_meas _)

theorem SlotRow.live_meas (j : Fin N) : MeasurableSet (r.live j) := by
  refine r.meas.inter ?_
  rw [ofPred_exists]
  exact MeasurableSet.iUnion fun w =>
    (r.box_meas j w).inter (r.plan.meas_test r.tags.lit_meas w)

theorem SlotRow.box_some (j : Fin N) (h : X ∈ r.domain) : ∃ w, X ∈ r.atBox j w :=
  slotPlace_exists h j

theorem SlotRow.box_unique (h : X ∈ r.atBox j w) (h' : X ∈ r.atBox j v) : w = v :=
  SlotPlace.unique h h'

theorem SlotRow.box_lt (h : X ∈ r.atBox j w) (h' : X ∈ r.atBox k v) (hl : j < k) : w < v :=
  SlotPlace.lt h h' hl

theorem SlotRow.hot (h : X ∈ r.atBox j w) :
    2 ≤ (r.plan.controls r.tags.lit X w).card :=
  r.plan.two.trans ((r.plan.mem_hot).mp h.1)

theorem SlotRow.find_first (h : X ∈ r.atBox j w) :
    ∃ i, r.plan.box i = w ∧ X ∈ r.first i ∧ X ∈ r.tags.lit i := by
  let s := r.plan.controls r.tags.lit X w
  have hn : s.Nonempty := Finset.card_pos.mp (lt_of_lt_of_le (by decide : 0 < 2) (r.hot h))
  let i := s.min' hn
  have hi : i ∈ s := s.min'_mem hn
  obtain ⟨_,he,ha⟩ := r.plan.mem_controls.mp hi
  refine ⟨i,he,?_,ha⟩
  change i ∈ r.plan.controls r.tags.lit X (r.plan.box i) ∧
    ∀ l ∈ r.plan.controls r.tags.lit X (r.plan.box i), i ≤ l
  rw [he]
  exact ⟨hi,fun l hl => s.min'_le l hl⟩

end FPP3
