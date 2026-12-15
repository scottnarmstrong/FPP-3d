module

public import FPP3.Braids.RecordRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two-sided ratio in arbitrary units below time one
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

def GaugeRatioControl (ν : ProbabilityMeasure RationalField) (ρ β C : ℝ) : Prop :=
  ∀ s t : ℝ, 0 < s → s ≤ t → t ≤ 1 →
    (t/s)^ρ * gaugeEnvelope ν ρ s ≤ gaugeEnvelope ν ρ t ∧
    gaugeEnvelope ν ρ t ≤ C*((t/s)^β * gaugeEnvelope ν ρ s)

theorem gauge_ratio_power (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hβ : 1/2 < β) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      GaugeRatioControl ν ρ β C := by
  obtain ⟨K,hK,hh⟩ := near_record_ratio hρ hr hβ
  refine ⟨2*K,by linarith,?_⟩
  intro ν hν s t hs hst ht
  have ht' := hs.trans_le hst
  have hp := gaugeEnvelope_pos hν hr hs (hst.trans ht)
  have he : ρ ≤ β := by linarith
  refine ⟨gaugeEnvelope_ratio hν hr hs hst ht,?_⟩
  obtain ⟨i,hi,hu,hg⟩ := near_record hν hr ht' ht
  have hu' := stepSize_pos i
  have hk := zero_lt_one.trans_le hK
  rcases le_total (stepSize i) s with h | h
  · have h₁ := gaugeEnvelope_lower hν hr h (hst.trans ht)
    have h₂ : (s/stepSize i)^ρ * originGauge ν i ≤ K * gaugeEnvelope ν ρ s :=
      h₁.trans (le_mul_of_one_le_left hp.le hK)
    have h₃ := Real.rpow_le_rpow_of_exponent_le ((one_le_div hs).mpr hst) he
    have ha := mul_le_mul h₃ h₂
      (mul_nonneg (by positivity) (originGauge_exact hν i).1.le) (by positivity)
    rw [← mul_assoc,← Real.mul_rpow (by positivity) (by positivity),
      div_mul_div_cancel₀ hs.ne'] at ha
    linarith only [hg,ha]
  · have h₁ := (originGauge_le_envelope hν hr hu.1).trans (hh _ hν s i hs h hu)
    have h₂ := mul_le_mul_of_nonneg_left h₁
      (show 0 ≤ (t/stepSize i)^ρ by positivity)
    have h₃ := mul_le_mul_of_nonneg_right (power_factors hs ht' hu' hi he)
      (mul_nonneg hk.le hp.le)
    linarith only [hg,h₂,h₃]

theorem gauge_ratio (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      GaugeRatioControl ν ρ (11/20) C :=
  gauge_ratio_power hρ hr (by norm_num)

end FPP3
