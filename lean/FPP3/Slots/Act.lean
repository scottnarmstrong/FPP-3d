module

public import FPP3.Slots.Earlier
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One change at a test in a retained window
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M N : ℕ} {i l w v : Fin M} {j k : Fin N} {g : SlotGrid}
    {Z : Finset BraidSpace} {z z' : ↥Z} {X Y : Fin M → RationalField}
variable (r : SlotRow g Z M N)


def SlotRow.useAt (j : Fin N) (i : Fin M) (z : ↥Z) : Set (Fin M → RationalField) :=
  r.domain ∩ r.atBox j (r.plan.box i) ∩ {X | i ∉ r.plan.control ∧ (r.tags.tag z).atStep X i}

def SlotRow.outAt (j : Fin N) (i : Fin M) (z : ↥Z) : Set (Fin M → RationalField) :=
  r.domain ∩ r.atBox j (r.plan.box i) ∩
    {X | dist (g.win X i.castSucc) (z : BraidSpace) ≤ (g.W : ℝ) / 3}

def SlotGrid.shift (g : SlotGrid) (i : Fin M) (X Y : Fin M → RationalField) : Prop :=
  (∀ l, l ≠ i → X l = Y l) ∧ g.drop (X i) (Y i) (g.win X i.castSucc) (g.win X i.succ)

def SlotRow.move (j : Fin N) (X Y : Fin M → RationalField) : Prop :=
  ∃ (i : Fin M) (z : ↥Z), X ∈ r.useAt j i z ∧ g.shift i X Y

theorem SlotRow.use_meas (j : Fin N) (i : Fin M) (z : ↥Z) : MeasurableSet (r.useAt j i z) :=
  (r.meas.inter (r.box_meas _ _)).inter
    ((MeasurableSet.const _).inter ((r.tags.tag z).step_meas i))

theorem SlotRow.out_meas (j : Fin N) (i : Fin M) (z : ↥Z) : MeasurableSet (r.outAt j i z) :=
  (r.meas.inter (r.box_meas _ _)).inter (measurableSet_le
    (((measurable_pi_apply i.castSucc).comp g.meas_win).dist measurable_const) measurable_const)

theorem SlotGrid.shift_meas (g : SlotGrid) (i : Fin M) :
    MeasurableSet {p : (Fin M → RationalField) × (Fin M → RationalField) | g.shift i p.1 p.2} := by
  refine MeasurableSet.inter ?_ ?_
  · change MeasurableSet {p : (Fin M → RationalField) × (Fin M → RationalField) |
      ∀ l, l ≠ i → p.1 l = p.2 l}
    simp only [ofPred_forall]
    exact MeasurableSet.iInter fun l => MeasurableSet.iInter fun _ =>
      measurableSet_eq_fun ((measurable_pi_apply l).comp measurable_fst)
        ((measurable_pi_apply l).comp measurable_snd)
  exact g.win_meas (M := M) (A := fun (x : (Fin M → RationalField) × (Fin M → RationalField)) p => g.drop (x.1 i) (x.2 i) (p i.castSucc) (p i.succ))
    measurable_fst fun _ _ => g.drop_meas ((measurable_pi_apply i).comp measurable_fst)
      ((measurable_pi_apply i).comp measurable_snd) _ _

theorem SlotRow.move_meas (j : Fin N) :
    MeasurableSet {p : (Fin M → RationalField) × (Fin M → RationalField) | r.move j p.1 p.2} := by
  unfold SlotRow.move
  simp only [ofPred_exists]
  exact MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun z =>
    (measurable_fst (r.use_meas j i z)).inter (g.shift_meas i)

theorem SlotRow.use_exists (hx : X ∈ r.live j) : ∃ i z, X ∈ r.useAt j i z := by
  obtain ⟨hd,w,hw,i,rfl,hi,z,hz⟩ := hx
  exact ⟨i,z,⟨hd,hw⟩,hi,hz⟩

theorem SlotRow.move_price (h : r.move j X Y) : g.price Y + 1 ≤ g.price X := by
  obtain ⟨i,_,_,he,hd⟩ := h
  exact SlotGrid.save he hd.1

end FPP3
