module

public import FPP3.Braids.PrefixIncrement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The least cumulative budget from the initial point
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}

theorem prefix_budget (h : ActionLe X w S s t c) (hS : S ⊆ Icc s t)
    (hs : s ∈ S) (ht : t ∈ S) :
    FitsBudget X (fun l => (w l,prefixPrice X w S s l)) S :=
  fun _ hl _ hm hlm => prefix_increment h hs ht hl hm (hS hl).1 hlm (hS hm).2

theorem prefix_budget_min (hb : FitsBudget X (fun i => (w i,p₀ i)) S)
    (hs : s ∈ S) (ht : t ∈ S) (hst : s ≤ t) :
    prefixPrice X w S s t ≤ p₀ t - p₀ s :=
  prefixPrice_le (actionLe_of_budget ⟨p₀,le_rfl,hb⟩) hs ht hst

theorem budget_of_actionLe (h : ActionLe X w S s t c) (hS : S ⊆ Icc s t)
    (hs : s ∈ S) (ht : t ∈ S) :
    HasBudget X w S s t c := by
  refine ⟨prefixPrice X w S s,?_,prefix_budget h hS hs ht⟩
  rw [prefixPrice_self X w hs,sub_zero]
  exact prefixPrice_le h hs ht (hS hs).2

end FPP3
