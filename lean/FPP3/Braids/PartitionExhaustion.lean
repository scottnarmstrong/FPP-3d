module

public import FPP3.Braids.PathWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every fixed partition appears eventually in an increasing time mesh
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}
variable {M : ℕ → Set ℚ}

theorem mesh_exhaustion_mem (hM : Monotone M) (hS : ⋃ j, M j = S)
    (hu : u ∈ S) : ∀ᶠ j in atTop, u ∈ M j := by
  rw [← hS,mem_iUnion] at hu
  obtain ⟨j,hj⟩ := hu
  exact (eventually_ge_atTop j).mono (fun _ h => hM h hj)

theorem partition_exhaustion (hM : Monotone M) (hS : ⋃ j, M j = S)
    (h : PathPartition S s t L) :
    ∀ᶠ j in atTop, PathPartition (M j) s t L := by
  induction L generalizing s with
  | nil =>
    rw [PathPartition] at h
    filter_upwards [mesh_exhaustion_mem hM hS h.1] with j hj
    rw [PathPartition]
    exact ⟨hj,h.2⟩
  | cons u L ih =>
    rw [PathPartition] at h
    filter_upwards [mesh_exhaustion_mem hM hS h.1,ih h.2.2] with j hj hj'
    rw [PathPartition]
    exact ⟨hj,h.2.1,hj'⟩

end FPP3
