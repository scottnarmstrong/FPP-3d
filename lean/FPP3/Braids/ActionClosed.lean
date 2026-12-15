module

public import FPP3.Braids.PartitionContinuous
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Closedness of the rational action epigraph
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}

theorem actionLe_closed (S : Set ℚ) (s t : ℚ) (c : ℝ) :
    IsClosed {z : RationalField × RationalTrajectory | ActionLe z.1 z.2 S s t c} := by
  unfold ActionLe
  refine closed_all fun L => closed_all fun _ => ?_
  exact isClosed_le (partitionCost_continuous s L) continuous_const

theorem actionLe_epigraph_closed (S : Set ℚ) (s t : ℚ) :
    IsClosed {z : (RationalField × RationalTrajectory) × ℝ | ActionLe z.1.1 z.1.2 S s t z.2} := by
  unfold ActionLe
  refine closed_all fun L => closed_all fun _ => ?_
  exact isClosed_le ((partitionCost_continuous s L).comp continuous_fst) continuous_snd

theorem actionLe_closed_path (X : RationalField) (S : Set ℚ) (s t : ℚ) (c : ℝ) :
    IsClosed {w : RationalTrajectory | ActionLe X w S s t c} :=
  (actionLe_closed S s t c).preimage (continuous_const.prodMk continuous_id)

end FPP3
