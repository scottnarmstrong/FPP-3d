module

public import FPP3.Braids.PartitionExhaustion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Action bounds on all levels determine the full bound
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

theorem actionLe_mono (h : ActionLe X w T s t c) (hS : S ⊆ T) :
    ActionLe X w S s t c :=
  fun _ hL => h _ (partition_mono hL hS)

theorem actionLe_exhaustion (hM : Monotone M) (hS : ⋃ j, M j = S) :
    ActionLe X w S s t c ↔ ∀ j, ActionLe X w (M j) s t c := by
  constructor
  · intro h j
    apply actionLe_mono h
    rw [← hS]
    exact subset_iUnion _ _
  · intro h L hL
    obtain ⟨j,hj⟩ := (partition_exhaustion hM hS hL).exists
    exact h j _ hj

theorem actionHit_antitone (hM : Monotone M) (K : Set RationalTrajectory)
    (s t : ℚ) (c : ℝ) :
    Antitone (fun j => actionHit K (M j) s t c) :=
  fun _ _ h => actionHit_mono (hM h) K s t c

end FPP3
