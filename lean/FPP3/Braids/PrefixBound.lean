module

public import FPP3.Braids.PartitionValues
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite upper bounds for every prefix of a bounded-action path
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}

theorem actionLe_prefix (h : ActionLe X w S s t c)
    (hJ : PathPartition S u t J) :
    ActionLe X w S s u (c - partitionCost X w u J) := by
  intro L hL
  have hh := h (L ++ J) (partition_append hL hJ)
  rwa [partitionCost_append hL,← le_sub_iff_add_le] at hh

theorem prefix_bounded (h : ActionLe X w S s t c)
    (ht : t ∈ S) (hu : u ∈ S) (hut : u ≤ t) :
    BddAbove (partitionValues X w S s u) := by
  obtain ⟨J,hJ⟩ := partition_exists hu ht hut
  exact ⟨_,actionLe_upper (actionLe_prefix h hJ)⟩

theorem prefixPrice_self (X : RationalField) (w : RationalTrajectory) (hs : s ∈ S) :
    prefixPrice X w S s s = 0 := by
  have hh : IsGreatest (partitionValues X w S s s) 0 := by
    refine ⟨⟨[],by rw [PathPartition]; exact ⟨hs,rfl⟩,by rw [partitionCost]⟩,?_⟩
    rintro _ ⟨L,hL,rfl⟩
    rw [partition_self hL,partitionCost]
  exact hh.csSup_eq

end FPP3
