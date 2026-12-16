module

public import FPP3.Slots.Lift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moving from the central cost interval to the lower tail
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M N : ℕ} {i l w v : Fin M} {j k : Fin N} {g : SlotGrid}
    {Z : Finset BraidSpace} {z z' : ↥Z} {X Y : Fin M → RationalField}
variable (r : SlotRow g Z M N)


variable {S H : ℝ} (ν : Measure RationalField) [IsProbabilityMeasure ν]

def SlotGrid.center (g : SlotGrid) (S : ℝ) : Set (Fin M → RationalField) :=
  {X | |g.price X| ≤ 2 * S}

def SlotGrid.tail (g : SlotGrid) (S : ℝ) : Set (Fin M → RationalField) :=
  {X | g.price X < -S}

theorem SlotGrid.center_meas (g : SlotGrid) (S : ℝ) :
    MeasurableSet (g.center (M := M) S) :=
  measurableSet_le (by simpa only [Real.norm_eq_abs] using g.meas_price (M := M) |>.norm)
    measurable_const

theorem SlotGrid.tail_meas (g : SlotGrid) (S : ℝ) :
    MeasurableSet (g.tail (M := M) S) :=
  measurableSet_lt g.meas_price measurable_const

theorem SlotGrid.tail_sub (g : SlotGrid) (H S : ℝ) :
    g.tail (M := M) S ⊆ {X | ¬SlotSafe X g.grid g.W H S} :=
  fun _ h h' => not_lt_of_ge (abs_le.mp (g.bounds h')).1 h

def SlotRow.sourceSet (S : ℝ) : Set (Fin M → RationalField) :=
  g.center S ∩ {X | N ≤ (r.plan.hot r.tags.lit X).card ∧
    ∀ w ∈ r.plan.hot r.tags.lit X, r.plan.test r.tags.lit X w}

theorem SlotRow.source_meas (S : ℝ) : MeasurableSet (r.sourceSet S) :=
  (g.center_meas S).inter (r.plan.meas_event r.tags.lit_meas N)

theorem SlotRow.source_ready (S : ℝ) :
    r.sourceSet S ⊆ (r.moves ν).ready 0 N := by
  intro X hx
  refine (CutMoves.ready_iff _).mpr ⟨hx.2.1,fun j _ _ => ?_⟩
  obtain ⟨w,hw⟩ := r.box_some j hx.2.1
  exact ⟨hx.2.1,w,hw,hx.2.2 w hw.1⟩

theorem SlotRow.sends {d : ℕ} (hs : 3 * S < (2 : ℝ)^d) :
    (r.moves ν).sends 0 N (2^d) (r.sourceSet S) (g.tail S) := by
  refine ⟨univ,MeasurableSet.univ,Eventually.of_forall fun _ => mem_univ _,?_⟩
  intro X _ Y _ hx _ hw
  have he : g.price Y + ((2^d : ℕ) : ℝ) ≤ g.price X :=
    changeWalk.price hw (fun _ _ ⟨_,_,_,hm⟩ => r.move_price hm)
  push_cast at he
  have hh : |g.price X| ≤ 2 * S := hx.1
  change g.price Y < -S
  linarith only [he,(abs_le.mp hh).2,hs]

end FPP3
