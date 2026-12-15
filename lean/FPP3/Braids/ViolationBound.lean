module

public import FPP3.Braids.CodedViolation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform finite test bound for the cost on short paths
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}

theorem unitTail_nonneg (ν : ProbabilityMeasure RationalField) (H : ℝ) :
    0 ≤ unitTail ν H := measureReal_nonneg

theorem unitTail_le_one (ν : ProbabilityMeasure RationalField) (H : ℝ) :
    unitTail ν H ≤ 1 := by
  exact (measureReal_mono (subset_univ _)).trans (by simp)

theorem fast_violation_bound (hν : ScaledModel ν ρ)
    (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B) (hv : 0 ≤ v)
    (hh : (ν : Measure RationalField).real {X | ¬ RationalInterpolation X o ρ C v} ≤
      5000*exp (-v)) (H : ℝ) :
    (ν : Measure RationalField).real (fastViolation o B H) ≤
      5000*exp (-v) + chordCharge B (chordResolution ρ C B v) * unitTail ν (H-24) := by
  obtain ⟨hD,hd⟩ := chordResolution_spec hρ hC hB hv
  obtain ⟨hk,hη⟩ := codeScale_bounds hD
  have hp := unitTail_nonneg ν (H-24)
  rw [fastViolation_eq]
  refine (colored_tail (testCode hk) testValue (D := 20)
    (E := {X | ¬ RationalInterpolation X o ρ C v}) (by positivity : 0 ≤ 2*unitTail ν (H-24))
    (fun p => fixed_test hν hρ p H) ?_).trans (add_le_add hh ?_)
  · filter_upwards [hν.1] with X hX
    intro he p q hpq
    have hu : RationalInterpolation X o ρ C v := of_not_not he
    exact testCode_close (hd X hX.1 o hu) hη hpq
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (testCount B hD) hp

noncomputable def violationBudget (ρ C K α H : ℝ) : ℝ :=
  chordCharge (3*H) (chordResolution ρ C (3*H) (K*H^α+H))

theorem violationBudget_nonneg (ρ C K α H : ℝ) : 0 ≤ violationBudget ρ C K α H :=
  chordCharge_nonneg _ _

theorem powerBound_violationBudget (hρ : 0 < ρ) (hC : 0 ≤ C) (hK : 0 ≤ K) (hα : 0 ≤ α) :
    PowerBound (violationBudget ρ C K α) := by
  have hB := (powerBound_const (by norm_num : (0:ℝ) ≤ 3)).mul powerBound_id
  have hv := ((powerBound_const hK).mul (powerBound_id.rpow hα)).add powerBound_id
  exact powerBound_chordCharge hB (powerBound_chordResolution hρ hC hB hv)

end FPP3
