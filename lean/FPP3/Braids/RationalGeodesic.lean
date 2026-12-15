module

public import FPP3.Braids.TightSubstep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exact path realizing every point-to-point cost
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}

theorem rational_geodesic (hX : RationalComposes X)
    (s t : ℚ) (hst : s < t) (x y : BraidSpace) :
    ∃ γ : BudgetPath, γ s = (x,0) ∧ γ t = (y,X (rationalStep s t hst) (x,y)) ∧
      RationalGeodesic X γ s t := by
  have hh : BudgetStep X hst (x,0) (y,X (rationalStep s t hst) (x,y)) := by
    simp [BudgetStep]
  obtain ⟨γ,h₀,h₁,hγ⟩ := rational_budget_path hX hh
  refine ⟨γ,h₀,h₁,exact_substeps hX (hst := hst) hγ ?_⟩
  simp [ExactStep,h₀,h₁]

end FPP3
