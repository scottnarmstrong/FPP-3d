module

public import FPP3.Braids.PrefixBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equivalence of the partition and cumulative-budget formulations of action
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}

theorem actionLe_iff_budget (hS : S ⊆ Icc s t) (hs : s ∈ S) (ht : t ∈ S) :
    ActionLe X w S s t c ↔ HasBudget X w S s t c :=
  ⟨fun h => budget_of_actionLe h hS hs ht,actionLe_of_budget⟩

theorem actionLe_interval_iff (hst : s ≤ t) :
    ActionLe X w (Icc s t) s t c ↔ HasBudget X w (Icc s t) s t c :=
  actionLe_iff_budget (Subset.refl _) (left_mem_Icc.mpr hst) (right_mem_Icc.mpr hst)

theorem actionLe_price (h : ActionLe X w S s t c)
    (hS : S ⊆ Icc s t) (hs : s ∈ S) (ht : t ∈ S) :
    ActionLe X w S s t (prefixPrice X w S s t) := by
  refine actionLe_of_budget ⟨prefixPrice X w S s,?_,prefix_budget h hS hs ht⟩
  rw [prefixPrice_self X w hs,sub_zero]

end FPP3
