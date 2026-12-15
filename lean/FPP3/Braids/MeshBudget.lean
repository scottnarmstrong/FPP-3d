module

public import FPP3.Braids.MeshStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From a single consecutive cost sum to every partition of the mesh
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

theorem actionLe_of_meshCost (hX : RationalComposes X) (he : StrictMono e)
    (h : meshCost X w e N ≤ c) :
    ActionLe X w (meshNodes e N) (e 0) (e N) c := by
  have hi := Function.leftInverse_invFun he.injective
  let p := fun s => meshCost X w e (Function.invFun e s)
  refine actionLe_of_budget ⟨p,?_,?_⟩
  · simp only [p,hi _,meshCost_zero,sub_zero]
    exact h
  · rintro _ ⟨j,_,rfl⟩ _ ⟨k,_,rfl⟩ hjk
    simp only [p,hi _]
    exact mesh_step hX w he (he.lt_iff_lt.mp hjk)

end FPP3
