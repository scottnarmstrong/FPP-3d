module

public import FPP3.Braids.BudgetInsertion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Feasible budget paths can be extended to any additional time in the interval
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}

theorem extend_budget (hX : RationalComposes X) (h : FitsBudget X γ F)
    (hs : s ∈ F) (ht : t ∈ F) (hm : m ∈ Icc s t) :
    ∃ δ, (F : Set ℚ).EqOn γ δ ∧ FitsBudget X δ (↑(insert m F) : Set ℚ) := by
  by_cases he : m ∈ F
  · rw [Finset.insert_eq_of_mem he]
    exact ⟨γ,fun _ _ => rfl,h⟩
  have hm' : m ∈ Ioo s t :=
    ⟨lt_of_le_of_ne hm.1 (fun e => he (e ▸ hs)),lt_of_le_of_ne hm.2 (fun e => he (e.symm ▸ ht))⟩
  obtain ⟨l,hl,n,hn,hlm,hmn,hL,hR⟩ := insertion_gap hs ht hm'
  rw [Finset.coe_insert]
  exact budget_insertion hX h hl hn hlm hmn hL hR

end FPP3
