module

public import FPP3.Braids.BudgetMesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A compatible sequence of feasible extensions
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {e : ℕ → ℚ} {J : ℕ → Finset ℚ} {Γ : ℕ → BudgetPath}

theorem budget_sequence (hX : RationalComposes X) (h : FitsBudget X γ F)
    (hs : s ∈ F) (ht : t ∈ F) (he : ∀ j, e j ∈ Icc s t) :
    ∃ Γ : ℕ → BudgetPath, Γ 0 = γ ∧
      (∀ j, FitsBudget X (Γ j) (budgetMesh F e j)) ∧
      (∀ j, (budgetMesh F e j : Set ℚ).EqOn (Γ j) (Γ (j+1))) := by
  let A (j : ℕ) := {δ : BudgetPath // FitsBudget X δ (budgetMesh F e j)}
  have hh (j : ℕ) (u : A j) :
      ∃ v : A (j+1), (budgetMesh F e j : Set ℚ).EqOn u.val v.val := by
    obtain ⟨δ,hu,hδ⟩ := extend_budget hX u.property
      (budgetMesh_contains e j hs) (budgetMesh_contains e j ht) (he j)
    exact ⟨⟨δ,by rw [budgetMesh_succ]; exact hδ⟩,hu⟩
  choose extend hextend using hh
  let G : ∀ j, A j := Nat.rec (motive := A)
    ⟨γ,by rw [budgetMesh_zero]; exact h⟩ extend
  exact ⟨fun j => (G j).val,rfl,fun j => (G j).property,fun j => hextend j (G j)⟩

end FPP3
