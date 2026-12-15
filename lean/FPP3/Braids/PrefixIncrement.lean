module

public import FPP3.Braids.PrefixBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Prefix prices pay every forward step
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}

theorem prefix_increment (h : ActionLe X w S s t c) (hs : s ∈ S) (ht : t ∈ S)
    (hl : l ∈ S) (hm : m ∈ S) (hsl : s ≤ l) (hlm : l < m) (hmt : m ≤ t) :
    X (rationalStep l m hlm) (w l,w m) ≤ prefixPrice X w S s m - prefixPrice X w S s l := by
  rw [le_sub_iff_add_le,add_comm,← le_sub_iff_add_le]
  apply csSup_le (partitionValues_nonempty X w hs hl hsl)
  rintro _ ⟨L,hL,rfl⟩
  rw [le_sub_iff_add_le]
  refine le_csSup (prefix_bounded h ht hm hmt) ?_
  exact ⟨L ++ [m],partition_append hL (partition_single hl hm hlm),
    by rw [partitionCost_append hL,partitionCost_single,linkCost_strict X w hlm]⟩

end FPP3
