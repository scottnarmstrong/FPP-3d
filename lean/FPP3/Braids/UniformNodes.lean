module

public import FPP3.Braids.UniformTimes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Times and costs on a uniform mesh
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}
variable {e : ℕ → ℚ} {N j k : ℕ}

def uniformNodes (s t : ℚ) (N : ℕ) : Set ℚ := meshNodes (uniformTimes s t N) N

theorem uniformNodes_subset (hst : s < t) (hN : 0 < N) :
    uniformNodes s t N ⊆ Icc s t := by
  have hh := meshNodes_interval (uniformTimes_strict hst hN) N
  rwa [uniformTimes_zero,uniformTimes_end s t hN] at hh

theorem uniformTimes_mem (hst : s < t) (hN : 0 < N) (hj : j ≤ N) :
    uniformTimes s t N j ∈ Icc s t :=
  uniformNodes_subset hst hN (meshNodes_mem _ hj)

theorem uniform_action_hit (hX : RationalComposes X) (hst : s < t) (hN : 0 < N) :
    X ∈ actionHit K (uniformNodes s t N) s t c ↔
      ∃ w ∈ K, meshCost X w (uniformTimes s t N) N ≤ c := by
  have hh := mesh_action_hit (K := K) (N := N) (c := c) hX (uniformTimes_strict hst hN)
  rwa [uniformTimes_zero,uniformTimes_end s t hN] at hh

end FPP3
