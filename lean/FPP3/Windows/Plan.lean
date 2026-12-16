module

public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Finset.Card

/-!
# Ordered windows of control and test slots
-/

@[expose] public section

open Set
open scoped Classical

namespace FPP3

/-- A monotone window index and a set of slots reserved for controls.
A retained window has at least two active controls. -/
structure WindowPlan (M : ℕ) where
  box : Fin M → Fin M
  mono : Monotone box
  control : Finset (Fin M)
  m : ℕ
  two : 2 ≤ m

variable {M : ℕ} {Ω : Type*} (W : WindowPlan M)

/-- Controls present in one window. -/
noncomputable def WindowPlan.controls (A : Fin M → Set Ω) (x : Ω) (w : Fin M) : Finset (Fin M) :=
  W.control.filter fun i => W.box i = w ∧ x ∈ A i

/-- Windows containing at least the threshold number of active controls. -/
noncomputable def WindowPlan.hot (A : Fin M → Set Ω) (x : Ω) : Finset (Fin M) :=
  Finset.univ.filter fun w => W.m ≤ (W.controls A x w).card

/-- There is an active test slot in the specified window. -/
def WindowPlan.test (A : Fin M → Set Ω) (x : Ω) (w : Fin M) : Prop :=
  ∃ i, W.box i = w ∧ i ∉ W.control ∧ x ∈ A i

theorem WindowPlan.mem_controls {A : Fin M → Set Ω} {x : Ω} {i w : Fin M} :
    i ∈ W.controls A x w ↔ i ∈ W.control ∧ W.box i = w ∧ x ∈ A i :=
  Finset.mem_filter

theorem WindowPlan.mem_hot {A : Fin M → Set Ω} {x : Ω} {w : Fin M} :
    w ∈ W.hot A x ↔ W.m ≤ (W.controls A x w).card := by
  simp only [WindowPlan.hot, Finset.mem_filter, Finset.mem_univ, true_and]

end FPP3
