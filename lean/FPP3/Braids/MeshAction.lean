module

public import FPP3.Braids.BudgetSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Action tests on a mesh use only its successive time steps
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

theorem mesh_action (hX : RationalComposes X) (he : StrictMono e) :
    ActionLe X w (meshNodes e N) (e 0) (e N) c ↔ meshCost X w e N ≤ c :=
  ⟨meshCost_of_actionLe he,actionLe_of_meshCost hX he⟩

theorem mesh_action_hit (hX : RationalComposes X) (he : StrictMono e) :
    X ∈ actionHit K (meshNodes e N) (e 0) (e N) c ↔
      ∃ w ∈ K, meshCost X w e N ≤ c := by
  unfold actionHit
  simp only [mem_ofPred_eq,mesh_action hX he]

theorem meshCost_continuous (e : ℕ → ℚ) (N : ℕ) :
    Continuous (fun z : RationalField × RationalTrajectory => meshCost z.1 z.2 e N) :=
  continuous_finsetSum _ (fun j _ => linkCost_continuous (e j) (e (j+1)))

end FPP3
