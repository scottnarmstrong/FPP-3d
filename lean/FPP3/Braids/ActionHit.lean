module

public import FPP3.Braids.ActionClosed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Closed action events for compact path constraints
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}

def actionHit (K : Set RationalTrajectory) (S : Set ℚ) (s t : ℚ) (c : ℝ) :
    Set RationalField :=
  {X | ∃ w ∈ K, ActionLe X w S s t c}

theorem actionHit_closed (hK : IsCompact K) (S : Set ℚ) (s t : ℚ) (c : ℝ) :
    IsClosed (actionHit K S s t c) :=
  closed_witness (A := fun X w => ActionLe X w S s t c) hK (actionLe_closed S s t c)

theorem actionHit_measurable (hK : IsCompact K) (S : Set ℚ) (s t : ℚ) (c : ℝ) :
    MeasurableSet (actionHit K S s t c) :=
  (actionHit_closed hK S s t c).measurableSet

theorem actionHit_mono (h : S ⊆ T) (K : Set RationalTrajectory) (s t : ℚ) (c : ℝ) :
    actionHit K T s t c ⊆ actionHit K S s t c := by
  rintro X ⟨w,hw,hX⟩
  exact ⟨w,hw,fun L hL => hX L (partition_mono hL h)⟩

end FPP3
