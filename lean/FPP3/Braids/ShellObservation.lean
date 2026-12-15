module

public import FPP3.Braids.ShellTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The normalized shell test is measured by a restriction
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


theorem shellObservation_eq (ν : ProbabilityMeasure RationalField) (ρ : ℝ)
    (t : ℚ) (z : BraidSpace) (j : ℕ) (X : RationalField)
    (ha : shellLeft σ ≤ a) (hab : a < b) (hb : b ≤ shellRight σ) (x y : BraidSpace) :
    rationalError (centeredShell ν ρ t z j (shellObservation t σ j X)) a b x y =
      rationalError (centeredShell ν ρ t z j X) a b x y := by
  let i := rationalStep a b hab
  let l := translateStep t (stretchStep (dyadicRat_pos j) i)
  have hl : (shellStart t σ j:ℝ) ≤ stepStart l := by
    change (↑(dyadicRat j*shellLeft σ+t):ℝ) ≤ ((dyadicRat j*a+t:ℚ):ℝ)
    exact_mod_cast add_le_add (mul_le_mul_of_nonneg_left ha (dyadicRat_pos j).le) le_rfl
  have hr : stepEnd l ≤ (shellStop t σ j:ℝ) := by
    change ((dyadicRat j*b+t:ℚ):ℝ) ≤ ((dyadicRat j*shellRight σ+t:ℚ):ℝ)
    exact_mod_cast add_le_add (mul_le_mul_of_nonneg_left hb (dyadicRat_pos j).le) le_rfl
  have he : shellObservation t σ j X l = X l := restrictRational_eq hl hr X
  rw [rationalError,rationalError,rationalCost_apply _ hab,rationalCost_apply _ hab]
  change shellObservation t σ j X l (motionWidth ν ρ j • x + z,motionWidth ν ρ j • y + z) /
    motionGauge ν ρ j - _ = X l _ / motionGauge ν ρ j - _
  rw [he]
  rfl

theorem shellObservation_control (ν : ProbabilityMeasure RationalField) (ρ C v : ℝ)
    (t : ℚ) (z : BraidSpace) (j : ℕ) (σ : Bool) (X : RationalField) :
    ShellControl (centeredShell ν ρ t z j (shellObservation t σ j X)) σ ρ C v ↔
      ShellControl (centeredShell ν ρ t z j X) σ ρ C v := by
  constructor
  · intro h m n a b ha hab hb ht x y hx hy
    rw [← shellObservation_eq ν ρ t z j X ha hab hb]
    exact h m n a b ha hab hb ht x y hx hy
  intro h m n a b ha hab hb ht x y hx hy
  rw [shellObservation_eq ν ρ t z j X ha hab hb]
  exact h m n a b ha hab hb ht x y hx hy

end FPP3
