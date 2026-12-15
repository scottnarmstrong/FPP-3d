module

public import FPP3.Braids.CriticalGeodesics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Ordered rational partitions and their cost sums
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}

abbrev RationalTrajectory := ℚ → BraidSpace

def PathPartition (S : Set ℚ) : ℚ → ℚ → List ℚ → Prop
  | s,t, [] => s ∈ S ∧ s = t
  | s,t, u :: L => s ∈ S ∧ s < u ∧ PathPartition S u t L

noncomputable def linkCost (X : RationalField) (w : RationalTrajectory) (s t : ℚ) : ℝ :=
  if h : s < t then X (rationalStep s t h) (w s,w t) else 0

noncomputable def partitionCost (X : RationalField) (w : RationalTrajectory) : ℚ → List ℚ → ℝ
  | _, [] => 0
  | s, u :: L => linkCost X w s u + partitionCost X w u L

def ActionLe (X : RationalField) (w : RationalTrajectory)
    (S : Set ℚ) (s t : ℚ) (c : ℝ) : Prop :=
  ∀ L, PathPartition S s t L → partitionCost X w s L ≤ c

theorem partition_single (hs : s ∈ S) (ht : t ∈ S) (hst : s < t) :
    PathPartition S s t [t] := by
  simp [PathPartition,hs,ht,hst]

theorem linkCost_strict (X : RationalField) (w : RationalTrajectory) (h : s < t) :
    linkCost X w s t = X (rationalStep s t h) (w s,w t) := by
  simp [linkCost,h]

theorem partitionCost_single (X : RationalField) (w : RationalTrajectory) (s t : ℚ) :
    partitionCost X w s [t] = linkCost X w s t := by
  simp [partitionCost]

end FPP3
