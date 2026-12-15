module

public import FPP3.Braids.MeshCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cumulative mesh costs dominate every connection between mesh nodes
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}
variable {e : ℕ → ℚ} {N j k : ℕ}

theorem mesh_step (hX : RationalComposes X) (w : RationalTrajectory)
    (he : StrictMono e) (hjk : j < k) :
    BudgetStep X (he hjk) (w (e j),meshCost X w e j) (w (e k),meshCost X w e k) := by
  induction k, hjk using Nat.le_induction with
  | base =>
    unfold BudgetStep
    rw [meshCost_succ X w he]
    simp
  | succ k hk ih =>
    refine budget_step_trans (hmn := he (Nat.lt_succ_self k)) hX ih ?_
    unfold BudgetStep
    rw [meshCost_succ X w he]
    simp

end FPP3
