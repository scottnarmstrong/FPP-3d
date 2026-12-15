module

public import FPP3.Braids.ShellInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A closed test using only costs of chords lying in the shell
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish


def ShellControl (X : RationalField) (σ : Bool) (ρ C v : ℝ) : Prop :=
  ∀ (m n : ℕ) (a b : ℚ), shellLeft σ ≤ a → a < b → b ≤ shellRight σ →
    (b:ℝ)-a ≤ dyadicSize n → ∀ x y : BraidSpace, ‖x‖ ≤ (2:ℝ)^m → ‖y‖ ≤ (2:ℝ)^m →
      |rationalError X a b x y| ≤ enlargedBudget ρ C v m n

theorem shellControl_closed (σ : Bool) (ρ C v : ℝ) :
    IsClosed {X | ShellControl X σ ρ C v} := by
  refine closed_all fun _ => closed_all fun _ => closed_all fun a => closed_all fun b =>
    closed_all fun _ => closed_all fun hab => closed_all fun _ => closed_all fun _ =>
    closed_all fun x => closed_all fun y => closed_all fun _ => closed_all fun _ => ?_
  exact isClosed_le ((rationalCost_continuous hab x y).sub continuous_const).abs continuous_const

theorem RationalInterpolation.shell (h : RationalInterpolation X (shellLeft σ) ρ C v) :
    ShellControl X σ ρ C v := by
  have he : shellRight σ ≤ shellLeft σ + 1 := by cases σ <;> norm_num [shellRight,shellLeft]
  exact fun m n a b ha hab hb => h m n a b ha hab (hb.trans he)

noncomputable def centeredShell (ν : ProbabilityMeasure RationalField) (ρ : ℝ)
    (t : ℚ) (z : BraidSpace) (j : ℕ) (X : RationalField) : RationalField :=
  motionField ν ρ j (translateRational t z X)

theorem centeredShell_continuous (ν : ProbabilityMeasure RationalField) (ρ : ℝ)
    (t : ℚ) (z : BraidSpace) (j : ℕ) : Continuous (centeredShell ν ρ t z j) :=
  (stretchField_continuous _ _ _).comp (translateRational_continuous _ _)

theorem centeredShell_preserving (hν : RationalStationary ν) (ρ : ℝ)
    (t : ℚ) (z : BraidSpace) (j : ℕ) :
    MeasurePreserving (centeredShell ν ρ t z j) (ν : Measure RationalField)
      (motionLaw ν ρ j : Measure RationalField) :=
  (motionField_preserving ν ρ j).comp (hν t z)

end FPP3
