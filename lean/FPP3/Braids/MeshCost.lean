module

public import FPP3.Braids.ActionHitLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Successive costs along a finite ordered mesh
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

def meshNodes (e : ℕ → ℚ) (N : ℕ) : Set ℚ :=
  e '' Iic N

noncomputable def meshCost (X : RationalField) (w : RationalTrajectory)
    (e : ℕ → ℚ) (N : ℕ) : ℝ :=
  ∑ j ∈ Finset.range N, linkCost X w (e j) (e (j+1))

theorem meshNodes_mem (e : ℕ → ℚ) (hj : j ≤ N) : e j ∈ meshNodes e N :=
  ⟨j,hj,rfl⟩

theorem meshNodes_interval (he : StrictMono e) (N : ℕ) :
    meshNodes e N ⊆ Icc (e 0) (e N) := by
  rintro _ ⟨j,hj,rfl⟩
  exact ⟨he.monotone (Nat.zero_le _),he.monotone hj⟩

theorem meshCost_zero (X : RationalField) (w : RationalTrajectory) (e : ℕ → ℚ) :
    meshCost X w e 0 = 0 := by
  simp [meshCost]

theorem meshCost_succ (X : RationalField) (w : RationalTrajectory) (he : StrictMono e)
    (j : ℕ) : meshCost X w e (j+1) =
      meshCost X w e j + X (rationalStep (e j) (e (j+1)) (he (Nat.lt_succ_self j)))
        (w (e j),w (e (j+1))) := by
  rw [meshCost,Finset.sum_range_succ,meshCost,linkCost_strict X w (he (Nat.lt_succ_self j))]

end FPP3
