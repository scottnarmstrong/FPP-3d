module

public import FPP3.Braids.RationalPath
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equality on a full step forces equality on both parts
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}

def ExactStep (X : RationalField) {l m : ℚ} (hlm : l < m) (p q : BudgetNode) : Prop :=
  X (rationalStep l m hlm) (p.1,q.1) = q.2 - p.2

theorem exact_step_split (hX : RationalComposes X) {hlm : l < m} {hmn : m < n}
    (h₁ : BudgetStep X hlm p q) (h₂ : BudgetStep X hmn q r)
    (he : ExactStep X (hlm.trans hmn) p r) :
    ExactStep X hlm p q ∧ ExactStep X hmn q r := by
  have hh := (hX _ _ _ hlm hmn p.1 r.1).1 q.1
  unfold BudgetStep at h₁ h₂
  unfold ExactStep at *
  rw [he] at hh
  constructor <;> linarith only [h₁,h₂,hh]

end FPP3
