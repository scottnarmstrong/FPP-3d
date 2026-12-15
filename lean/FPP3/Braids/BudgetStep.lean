module

public import FPP3.Braids.RationalCompactSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A path node carries both position and cumulative cost
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}

abbrev BudgetNode := BraidSpace × ℝ
abbrev BudgetPath := ℚ → BudgetNode

def BudgetStep (X : RationalField) {l m : ℚ} (hlm : l < m) (p q : BudgetNode) : Prop :=
  X (rationalStep l m hlm) (p.1,q.1) ≤ q.2 - p.2

variable {p q r : BudgetNode}

theorem budget_step_trans (hX : RationalComposes X) {hlm : l < m} {hmn : m < n}
    (h₁ : BudgetStep X hlm p q) (h₂ : BudgetStep X hmn q r) :
    BudgetStep X (hlm.trans hmn) p r := by
  unfold BudgetStep at *
  refine ((hX _ _ _ hlm hmn p.1 r.1).1 q.1).trans ?_
  linarith only [h₁,h₂]

theorem budget_step_split (hX : RationalComposes X) (hlm : l < m) (hmn : m < n)
    (h : BudgetStep X (hlm.trans hmn) p r) :
    ∃ q, BudgetStep X hlm p q ∧ BudgetStep X hmn q r := by
  obtain ⟨z,hz⟩ := (hX _ _ _ hlm hmn p.1 r.1).2
  refine ⟨(z,p.2 + X (rationalStep l m hlm) (p.1,z)),?_,?_⟩
  · simp [BudgetStep]
  · change X (rationalStep m n hmn) (z,r.1) ≤ r.2 - (p.2 + X (rationalStep l m hlm) (p.1,z))
    unfold BudgetStep at h
    linarith only [h,hz]

end FPP3
