module

public import FPP3.Braids.RationalGrid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Factorial meshes recover compact action tests using only short steps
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

theorem factorial_mesh_mono (s t : ℚ) :
    Monotone (fun j => uniformNodes s t (Nat.factorial j)) :=
  fun _ _ h => uniformNodes_refine s t (Nat.factorial_pos _) (Nat.factorial_pos _)
    (Nat.factorial_dvd_factorial h)

theorem factorial_mesh_union (hst : s < t) :
    (⋃ j, uniformNodes s t (Nat.factorial j)) = Icc s t := by
  refine Subset.antisymm (iUnion_subset (fun j =>
    uniformNodes_subset hst (Nat.factorial_pos j))) ?_
  intro u hu
  obtain ⟨N,hN,hu⟩ := rational_grid_mem hst hu
  exact mem_iUnion.mpr ⟨N,uniformNodes_refine s t hN (Nat.factorial_pos N)
    (Nat.dvd_factorial hN le_rfl) hu⟩

theorem factorial_mesh_action (hX : RationalComposes X)
    (hst : s < t) (hK : IsCompact K) (c : ℝ) :
    ∀ᶠ j in atTop, (∃ w ∈ K, meshCost X w (uniformTimes s t (Nat.factorial j)) (Nat.factorial j) ≤ c) ↔
      X ∈ actionHit K (Icc s t) s t c := by
  filter_upwards [actionHit_eventually hK (factorial_mesh_mono s t)
    (factorial_mesh_union hst) s t c X] with j hj
  exact (uniform_action_hit hX hst (Nat.factorial_pos j)).symm.trans hj

end FPP3
