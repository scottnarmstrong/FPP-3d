module

public import FPP3.Braids.SiteCoordinates
public import FPP3.Braids.OrientedArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact scaling of ordered and two-sided costs
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}


theorem localField_cost (ν : ProbabilityMeasure RationalField) (hr : 0 < r)
    (t : ℚ) (z : BraidSpace) (X : RationalField) (a b : ℚ) (x y : BraidSpace) :
    rationalCost (localField ν hr t z X) a b x y =
      rationalCost X (worldTime r t a) (worldTime r t b)
        (worldPoint (localWidth ν r) z x) (worldPoint (localWidth ν r) z y) /
          localGauge ν r := by
  by_cases hab : a < b
  · rw [rationalCost_apply _ hab,rationalCost_apply _ (worldTime_strict hr t hab)]
    rfl
  have hh : ¬ worldTime r t a < worldTime r t b :=
    fun h => hab ((worldTime_strict hr t).lt_iff_lt.mp h)
  simp [rationalCost,hab,hh]

theorem localField_arc (ν : ProbabilityMeasure RationalField) (hr : 0 < r)
    (t : ℚ) (z : BraidSpace) (X : RationalField) (a b : ℚ) (x y : BraidSpace) :
    arcCost (localField ν hr t z X) a b x y =
      arcCost X (worldTime r t a) (worldTime r t b)
        (worldPoint (localWidth ν r) z x) (worldPoint (localWidth ν r) z y) /
          localGauge ν r := by
  simp only [arcCost,(worldTime_strict hr t).le_iff_le]
  split <;> rw [localField_cost]

theorem localTrack_cost (hr : 0 < r) (hW : 0 < localWidth ν r)
    (t : ℚ) (z : BraidSpace) (X : RationalField) (a b : ℚ) (w : RationalTrajectory) :
    rationalCost (localField ν hr t z X) a b
      (localTrack (localWidth ν r) r t z w a) (localTrack (localWidth ν r) r t z w b) =
      rationalCost X (worldTime r t a) (worldTime r t b)
        (w (worldTime r t a)) (w (worldTime r t b)) / localGauge ν r := by
  rw [localField_cost,localTrack,localTrack,worldPoint_local hW,worldPoint_local hW]

theorem localTrack_arc (hr : 0 < r) (hW : 0 < localWidth ν r)
    (t : ℚ) (z : BraidSpace) (X : RationalField) (a b : ℚ) (w : RationalTrajectory) :
    arcCost (localField ν hr t z X) a b
      (localTrack (localWidth ν r) r t z w a) (localTrack (localWidth ν r) r t z w b) =
      arcCost X (worldTime r t a) (worldTime r t b)
        (w (worldTime r t a)) (w (worldTime r t b)) / localGauge ν r := by
  rw [localField_arc,localTrack,localTrack,worldPoint_local hW,worldPoint_local hW]

theorem localTrack_dist (hW : 0 < W) (r t : ℚ) (z : BraidSpace)
    (w : RationalTrajectory) (a b : ℚ) :
    W * dist (localTrack W r t z w a) (localTrack W r t z w b) =
      dist (w (worldTime r t a)) (w (worldTime r t b)) := by
  rw [← worldPoint_dist hW z,localTrack,localTrack,worldPoint_local hW,worldPoint_local hW]

end FPP3
