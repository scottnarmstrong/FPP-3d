module

public import FPP3.Braids.StableNodes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extension of a feasible finite mesh to all rational times
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {e : ℕ → ℚ} {J : ℕ → Finset ℚ} {Γ : ℕ → BudgetPath}

theorem budget_completion (hX : RationalComposes X) (h : FitsBudget X γ F)
    (hs : s ∈ F) (ht : t ∈ F) (hst : s ≤ t) :
    ∃ δ, (F : Set ℚ).EqOn γ δ ∧ FitsBudget X δ (Icc s t) := by
  obtain ⟨e,he,hJ⟩ := rational_mesh hst F
  obtain ⟨Γ,h₀,hΓ,h₁⟩ := budget_sequence hX h hs ht he
  obtain ⟨δ,hδ⟩ := stable_nodes (budgetMesh_mono F e) h₁
  refine ⟨δ,by simpa only [h₀,budgetMesh_zero] using hδ 0,?_⟩
  intro l hl m hm hlm
  obtain ⟨j,hj⟩ := hJ l hl
  obtain ⟨k,hk⟩ := hJ m hm
  have hh := fitsBudget_eqOn (hΓ (max j k)) (hδ _)
  exact hh l (budgetMesh_mono F e (le_max_left _ _) hj)
    m (budgetMesh_mono F e (le_max_right _ _) hk) hlm

end FPP3
