module

public import FPP3.Braids.PartitionExtension
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Telescoping the budget constraints over arbitrary partitions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}

def HasBudget (X : RationalField) (w : RationalTrajectory)
    (S : Set ℚ) (s t : ℚ) (c : ℝ) : Prop :=
  ∃ p₀ : ℚ → ℝ, p₀ t - p₀ s ≤ c ∧ FitsBudget X (fun i => (w i,p₀ i)) S

theorem partitionCost_budget (h : PathPartition S s t L)
    (hb : FitsBudget X (fun i => (w i,p₀ i)) S) :
    partitionCost X w s L ≤ p₀ t - p₀ s := by
  induction L generalizing s with
  | nil =>
    rw [PathPartition] at h
    rw [h.2,partitionCost,sub_self]
  | cons u L ih =>
    rw [PathPartition] at h
    have hh := hb s h.1 u (partition_ends h.2.2).1 h.2.1
    change X (rationalStep s u h.2.1) (w s,w u) ≤ p₀ u - p₀ s at hh
    rw [partitionCost,linkCost_strict X w h.2.1]
    linarith only [hh,ih h.2.2]

end FPP3
