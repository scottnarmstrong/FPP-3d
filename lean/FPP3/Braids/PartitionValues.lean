module

public import FPP3.Braids.ActionBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The set of finite partition sums
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}

def partitionValues (X : RationalField) (w : RationalTrajectory)
    (S : Set ℚ) (s t : ℚ) : Set ℝ :=
  {z | ∃ L, PathPartition S s t L ∧ partitionCost X w s L = z}

/-- Used when the partition sums over the indicated prefix are bounded above. -/
noncomputable def prefixPrice (X : RationalField) (w : RationalTrajectory)
    (S : Set ℚ) (s t : ℚ) : ℝ :=
  sSup (partitionValues X w S s t)

theorem partitionValues_nonempty (X : RationalField) (w : RationalTrajectory)
    (hs : s ∈ S) (ht : t ∈ S) (hst : s ≤ t) :
    (partitionValues X w S s t).Nonempty := by
  obtain ⟨L,hL⟩ := partition_exists hs ht hst
  exact ⟨_,L,hL,rfl⟩

theorem actionLe_upper (h : ActionLe X w S s t c) :
    c ∈ upperBounds (partitionValues X w S s t) := by
  rintro _ ⟨L,hL,rfl⟩
  exact h L hL

theorem prefixPrice_le (h : ActionLe X w S s t c) (hs : s ∈ S) (ht : t ∈ S) (hst : s ≤ t) :
    prefixPrice X w S s t ≤ c :=
  csSup_le (partitionValues_nonempty X w hs ht hst) (actionLe_upper h)

end FPP3
