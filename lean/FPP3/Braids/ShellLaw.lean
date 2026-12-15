module

public import FPP3.Braids.ShellObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The probability of failure at one signed shell and one record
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


def badShell (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (σ : Bool) (j k : ℕ) : Set RationalField :=
  {X | ¬ShellControl (centeredShell ν ρ t z j X) σ ρ C (Z*shellInflation (shellDistance j k))}

theorem badShell_measurable (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (σ : Bool) (j k : ℕ) :
    MeasurableSet (badShell ν ρ C Z t z σ j k) :=
  ((shellControl_closed _ _ _ _).preimage (centeredShell_continuous ν ρ t z j)).measurableSet.compl

theorem badShell_preimage (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (σ : Bool) (j k : ℕ) :
    shellObservation t σ j ⁻¹' badShell ν ρ C Z t z σ j k = badShell ν ρ C Z t z σ j k := by
  ext X
  exact not_congr (shellObservation_control _ _ _ _ _ _ _ _ _)

def ShellLaw (ν : ProbabilityMeasure RationalField) (ρ C : ℝ) : Prop :=
  ∀ Z : ℝ, 0 ≤ Z → ∀ t z σ j k,
    (ν : Measure RationalField).real (badShell ν ρ C Z t z σ j k) ≤
      5000*exp (-Z*shellInflation (shellDistance j k))

theorem shell_law (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ C : ℝ, 0 < C ∧ ShellLaw ν ρ C := by
  obtain ⟨C,hC,hh⟩ := uniform_interpolation hρ (by linarith)
  refine ⟨C,hC,fun Z hZ t z σ j k => ?_⟩
  let v := Z*shellInflation (shellDistance j k)
  let A := {X | ¬RationalInterpolation X (shellLeft σ) ρ C v}
  have hv : 0 ≤ v := mul_nonneg hZ (zero_le_one.trans (shellInflation_one _))
  have he := (centeredShell_preserving hν.1.1.2.2.2.1 ρ t z j).measure_preimage_le A
  rw [neg_mul]
  refine le_trans (measureReal_mono ?_) ((ENNReal.toReal_mono (measure_ne_top _ _) he).trans
    (hh _ (motionLaw_scaled hν hr j) _ _ hv))
  exact fun _ h h' => h (RationalInterpolation.shell h')

end FPP3
