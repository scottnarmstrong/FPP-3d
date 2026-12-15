module

public import FPP3.Braids.PartitionBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Concatenating partitions and summing their costs
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}

theorem partition_append (h : PathPartition S s t L) (hJ : PathPartition S t u J) :
    PathPartition S s u (L ++ J) := by
  induction L generalizing s with
  | nil =>
    rw [PathPartition] at h
    rw [h.2,List.nil_append]
    exact hJ
  | cons i L ih =>
    rw [PathPartition] at h
    rw [List.cons_append,PathPartition]
    exact ⟨h.1,h.2.1,ih h.2.2⟩

theorem partitionCost_append (h : PathPartition S s t L)
    (X : RationalField) (w : RationalTrajectory) (J : List ℚ) :
    partitionCost X w s (L ++ J) = partitionCost X w s L + partitionCost X w t J := by
  induction L generalizing s with
  | nil =>
    rw [PathPartition] at h
    rw [h.2,List.nil_append,partitionCost,zero_add]
  | cons i L ih =>
    rw [PathPartition] at h
    rw [List.cons_append,partitionCost,partitionCost,ih h.2.2,add_assoc]

theorem partition_exists (hs : s ∈ S) (ht : t ∈ S) (hst : s ≤ t) :
    ∃ L, PathPartition S s t L := by
  rcases hst.eq_or_lt with he|he
  · exact ⟨[],by rw [PathPartition]; exact ⟨hs,he⟩⟩
  · exact ⟨[t],partition_single hs ht he⟩

end FPP3
