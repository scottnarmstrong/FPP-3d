module

public import FPP3.Slots.Track
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurability of finite cost comparisons on a grid
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M : ℕ} {W : ℚ} {H S R : ℝ} {G : Finset BraidSpace}
    {p q : Fin (M + 1) → BraidSpace} {X Y : Fin M → RationalField} {i : Fin M}

theorem slotLegal_finite (G : Finset BraidSpace) (W : ℚ) :
    {p : Fin (M + 1) → BraidSpace | SlotLegal G W p}.Finite :=
  (Set.Finite.pi (fun _ => G.finite_toSet)).subset fun _ h _ _ => h.2.2.1 _

theorem slotCost_measurable (W : ℚ) (hW : 0 < W) (p : Fin (M + 1) → BraidSpace) :
    Measurable fun X => slotCost X W p :=
  (continuous_finsetSum _ fun i _ =>
    (rationalCost_continuous (neg_lt_self hW) (p i.castSucc) (p i.succ)).comp
      (continuous_apply i)).measurable

theorem slotLegal_all {Ω : Type*} [MeasurableSpace Ω]
    {A : Ω → (Fin (M + 1) → BraidSpace) → Prop}
    (h : ∀ p, SlotLegal G W p → MeasurableSet {X | A X p}) :
    MeasurableSet {X | ∀ p, SlotLegal G W p → A X p} := by
  rw [show {X | ∀ p, SlotLegal G W p → A X p} =
    ⋂ p ∈ {p | SlotLegal G W p}, {X | A X p} by ext; simp]
  exact (slotLegal_finite G W).measurableSet_biInter h

theorem slotLegal_some {Ω : Type*} [MeasurableSpace Ω]
    {A : Ω → (Fin (M + 1) → BraidSpace) → Prop}
    (h : ∀ p, SlotLegal G W p → MeasurableSet {X | A X p}) :
    MeasurableSet {X | ∃ p, SlotLegal G W p ∧ A X p} := by
  rw [show {X | ∃ p, SlotLegal G W p ∧ A X p} =
    ⋃ p ∈ {p | SlotLegal G W p}, {X | A X p} by ext; simp]
  exact (slotLegal_finite G W).measurableSet_biUnion h

theorem measurableSet_slotSafe (W : ℚ) (G : Finset BraidSpace) (H S : ℝ) (hW : 0 < W) :
    MeasurableSet {X : Fin M → RationalField | SlotSafe X G W H S} := by
  unfold SlotSafe
  refine MeasurableSet.inter (slotLegal_some fun p _ =>
    measurableSet_le (slotCost_measurable _ hW p) measurable_const) ?_
  refine MeasurableSet.inter (slotLegal_all fun p _ =>
    measurableSet_le measurable_const (slotCost_measurable _ hW p)) ?_
  refine slotLegal_all fun p _ => MeasurableSet.imp (slotLegal_all fun q _ =>
    measurableSet_le (slotCost_measurable _ hW p)
      ((slotCost_measurable _ hW q).add measurable_const)) ?_
  generalize (∀ i : Fin M, dist (p i.castSucc) (p i.succ) ≤ (W : ℝ) / 10) = c
  by_cases hc : c <;> simp [hc]

end FPP3
