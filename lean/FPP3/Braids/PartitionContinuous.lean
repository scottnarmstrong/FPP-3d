module

public import FPP3.Braids.BudgetEquivalence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint continuity of each finite partition sum
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}

theorem linkCost_continuous (s t : ℚ) :
    Continuous (fun z : RationalField × RationalTrajectory => linkCost z.1 z.2 s t) := by
  by_cases h : s < t
  · simp_rw [linkCost_strict _ _ h]
    exact (continuous_rational_move (rationalStep s t h)).comp
      (continuous_fst.prodMk (((continuous_apply s).comp continuous_snd).prodMk
        ((continuous_apply t).comp continuous_snd)))
  · simp only [linkCost,h,dite_false]
    exact continuous_const

theorem partitionCost_continuous (s : ℚ) (L : List ℚ) :
    Continuous (fun z : RationalField × RationalTrajectory => partitionCost z.1 z.2 s L) := by
  induction L generalizing s with
  | nil =>
    simp only [partitionCost]
    exact continuous_const
  | cons t L ih =>
    simp only [partitionCost]
    exact (linkCost_continuous s t).add (ih t)

end FPP3
