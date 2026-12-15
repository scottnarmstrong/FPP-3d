module

public import FPP3.Braids.BudgetStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Feasible budgets on a set of rational times
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}

def FitsBudget (X : RationalField) (γ : BudgetPath) (S : Set ℚ) : Prop :=
  ∀ l ∈ S, ∀ m ∈ S, ∀ hlm : l < m, BudgetStep X hlm (γ l) (γ m)

theorem fitsBudget_mono (h : FitsBudget X γ S) (ht : T ⊆ S) :
    FitsBudget X γ T :=
  fun l hl m hm => h l (ht hl) m (ht hm)

theorem fitsBudget_eqOn (h : FitsBudget X γ S) (he : S.EqOn γ δ) :
    FitsBudget X δ S := by
  intro l hl m hm hlm
  rw [← he hl,← he hm]
  exact h l hl m hm hlm

theorem fitsBudget_left (hX : RationalComposes X) (h : FitsBudget X γ S)
    (hl : l ∈ S) (hs : s ∈ S) (hsl : s ≤ l) (hlm : l < m)
    (hq : BudgetStep X hlm (γ l) q) :
    BudgetStep X (hsl.trans_lt hlm) (γ s) q := by
  rcases hsl.eq_or_lt with he|he
  · subst s; exact hq
  · exact budget_step_trans hX (h s hs l hl he) hq

theorem fitsBudget_right (hX : RationalComposes X) (h : FitsBudget X γ S)
    (hn : n ∈ S) (ht : t ∈ S) (hnt : n ≤ t) (hmn : m < n)
    (hq : BudgetStep X hmn q (γ n)) :
    BudgetStep X (hmn.trans_le hnt) q (γ t) := by
  rcases hnt.eq_or_lt with he|he
  · subst t; exact hq
  · exact budget_step_trans hX hq (h n hn t ht he)

end FPP3
