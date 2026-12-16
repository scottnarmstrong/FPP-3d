module

public import FPP3.Slots.Winner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable tests on the winning path
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M : ℕ} {W : ℚ} {H S R : ℝ} {G : Finset BraidSpace}
    {p q : Fin (M + 1) → BraidSpace} {X Y : Fin M → RationalField} {i : Fin M}
variable {g : SlotGrid}

theorem SlotGrid.win_meas {Ω : Type*} [MeasurableSpace Ω] {f : Ω → Fin M → RationalField}
    (hf : Measurable f) {A : Ω → (Fin (M + 1) → BraidSpace) → Prop}
    (ha : ∀ p, SlotLegal g.grid g.W p → MeasurableSet {x | A x p}) :
    MeasurableSet {x | A x (g.win (f x))} := by
  have he : {x | A x (g.win (f x))} =
      {x | ∃ p, SlotLegal g.grid g.W p ∧ SlotWinner (f x) g.grid g.W p ∧ A x p} := by
    ext x
    exact ⟨fun h => ⟨_,g.legal _,g.winner _,h⟩,
      fun ⟨_,_,hp,h⟩ => show A x (g.win (f x)) from ((g.win_eq _).mpr hp).symm ▸ h⟩
  rw [he]
  exact slotLegal_some fun p hp => (hf (slotWinner_meas _ g.width p)).inter (ha p hp)

theorem SlotGrid.meas_price (g : SlotGrid) : Measurable (g.price (M := M)) := by
  intro s hs
  exact g.win_meas (M := M) (A := fun x p => slotCost x g.W p ∈ s)
    measurable_id fun p _ => slotCost_measurable _ g.width p hs

theorem SlotGrid.meas_win (g : SlotGrid) : Measurable (g.win (M := M)) := by
  intro s _
  exact g.win_meas (M := M) (A := fun _ p => p ∈ s)
    measurable_id fun p _ => MeasurableSet.const _

end FPP3
