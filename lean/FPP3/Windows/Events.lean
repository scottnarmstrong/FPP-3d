module

public import FPP3.Windows.Plan
public import Mathlib.MeasureTheory.MeasurableSpace.Constructions
public import Mathlib.Data.Fintype.Powerset

/-!
# Measurability of the retained windows
-/

public section

open Set

namespace FPP3

variable {M : ℕ} {Ω : Type*} [MeasurableSpace Ω] {A : Fin M → Set Ω} (W : WindowPlan M)

theorem WindowPlan.meas_controls (hA : ∀ i, MeasurableSet (A i)) (w : Fin M) :
    Measurable (fun x => W.controls A x w) := by
  refine measurable_finset_iff.mpr fun i => ?_
  simp only [W.mem_controls]
  exact measurable_const.and (measurable_const.and (hA i).mem)

theorem WindowPlan.meas_hot (hA : ∀ i, MeasurableSet (A i)) :
    Measurable (W.hot A) := by
  refine measurable_finset_iff.mpr fun w => ?_
  simp only [W.mem_hot]
  exact (measurable_of_countable (fun S : Finset (Fin M) => W.m ≤ S.card)).comp
    (W.meas_controls hA w)

theorem WindowPlan.meas_hot_card (hA : ∀ i, MeasurableSet (A i)) (N : ℕ) :
    MeasurableSet {x | N ≤ (W.hot A x).card} :=
  ((measurable_of_countable (fun S : Finset (Fin M) => N ≤ S.card)).comp (W.meas_hot hA)).setOf

theorem WindowPlan.meas_test (hA : ∀ i, MeasurableSet (A i)) (w : Fin M) :
    MeasurableSet {x | W.test A x w} :=
  (Measurable.exists (fun i : Fin M =>
    (measurable_const (a := W.box i = w)).and
      ((measurable_const (a := i ∉ W.control)).and (hA i).mem))).setOf

theorem WindowPlan.meas_all_tests (hA : ∀ i, MeasurableSet (A i)) :
    MeasurableSet {x | ∀ w ∈ W.hot A x, W.test A x w} :=
  (Measurable.forall (fun w : Fin M =>
    ((measurable_finset_mem w).comp (W.meas_hot hA)).imp
      (measurableSet_setOfPred.mp (W.meas_test hA w)))).setOf

theorem WindowPlan.meas_event (hA : ∀ i, MeasurableSet (A i)) (N : ℕ) :
    MeasurableSet {x | N ≤ (W.hot A x).card ∧ ∀ w ∈ W.hot A x, W.test A x w} :=
  (W.meas_hot_card hA N).inter (W.meas_all_tests hA)

end FPP3
