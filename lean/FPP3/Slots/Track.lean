module

public import FPP3.Portal.Setup
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite paths in a product of time blocks
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {M : ℕ} {W : ℚ} {H S R : ℝ} {G : Finset BraidSpace}
    {p q : Fin (M + 1) → BraidSpace} {X Y : Fin M → RationalField} {i : Fin M}

/-- Paths begin and end at zero, with bounded increments and vertices in the grid. -/
def SlotLegal (G : Finset BraidSpace) (W : ℚ) (p : Fin (M + 1) → BraidSpace) : Prop :=
  p 0 = 0 ∧ p (Fin.last M) = 0 ∧ (∀ j, p j ∈ G) ∧
  ∀ i : Fin M, dist (p i.castSucc) (p i.succ) ≤ (W : ℝ)

/-- The price of a vector of vertices in the independent blocks. -/
noncomputable def slotCost (X : Fin M → RationalField) (W : ℚ)
    (p : Fin (M + 1) → BraidSpace) : ℝ :=
  ∑ i : Fin M, rationalCost (X i) (-W) W (p i.castSucc) (p i.succ)

/-- A finite family of cost inequalities which ensures that even after a
saving of size at most three heights, the winning step is short. -/
def SlotSafe (X : Fin M → RationalField) (G : Finset BraidSpace) (W : ℚ) (H S : ℝ) : Prop :=
  (∃ p, SlotLegal G W p ∧ slotCost X W p ≤ S) ∧
  (∀ p, SlotLegal G W p → -S ≤ slotCost X W p) ∧
  ∀ p, SlotLegal G W p → (∀ q, SlotLegal G W q → slotCost X W p ≤ slotCost X W q + 3 * H) →
    ∀ i : Fin M, dist (p i.castSucc) (p i.succ) ≤ (W : ℝ) / 10

end FPP3
