module

public import FPP3.Braids.PathPartition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Endpoint membership and the trivial zero-length partition
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}

theorem partition_ends (h : PathPartition S s t L) :
    s ∈ S ∧ t ∈ S ∧ s ≤ t := by
  induction L generalizing s with
  | nil =>
    rw [PathPartition] at h
    exact ⟨h.1,h.2 ▸ h.1,h.2.le⟩
  | cons u L ih =>
    rw [PathPartition] at h
    obtain ⟨_,ht,hu⟩ := ih h.2.2
    exact ⟨h.1,ht,h.2.1.le.trans hu⟩

theorem partition_self (h : PathPartition S s s L) : L = [] := by
  cases L with
  | nil => rfl
  | cons u L =>
    rw [PathPartition] at h
    exact (h.2.1.not_ge (partition_ends h.2.2).2.2).elim

theorem partition_mono (h : PathPartition S s t L) (hS : S ⊆ T) :
    PathPartition T s t L := by
  induction L generalizing s with
  | nil =>
    rw [PathPartition] at h ⊢
    exact ⟨hS h.1,h.2⟩
  | cons u L ih =>
    rw [PathPartition] at h ⊢
    exact ⟨hS h.1,h.2.1,ih h.2.2⟩

end FPP3
