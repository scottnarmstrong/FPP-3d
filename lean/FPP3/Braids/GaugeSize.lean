module

public import FPP3.Braids.EnvelopeRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Absolute bounds and negative-tail estimates in the original limit units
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

theorem gaugeEnvelope_one (hν : MomentLimit ν) (hr : ρ ≤ 1/3) :
    1 ≤ gaugeEnvelope ν ρ 1 := by
  have he := originGauge_le_envelope hν hr unitStep_size.le
  rwa [unitStep_size,originGauge_unit hν] at he

theorem GaugeRatioControl.lower (h : GaugeRatioControl ν ρ β C) (hν : MomentLimit ν)
    (hr : ρ ≤ 1/3) (hC : 1 ≤ C) (hs : 0 < s) (hs' : s ≤ 1) :
    s^β/C ≤ gaugeEnvelope ν ρ s := by
  have he := (gaugeEnvelope_one hν hr).trans (h s 1 hs hs' le_rfl).2
  rw [Real.div_rpow zero_le_one hs.le,Real.one_rpow,one_div,
    ← div_eq_inv_mul,← mul_div_assoc,le_div_iff₀ (by positivity),one_mul] at he
  rw [div_le_iff₀ (zero_lt_one.trans_le hC),mul_comm]
  exact he

def GaugeEstimates (ν : ProbabilityMeasure RationalField) (ρ β : ℝ) : Prop :=
  ∃ C D c p : ℝ, 1 ≤ C ∧ 0 < D ∧ 0 < c ∧ 0 < p ∧ GaugeRatioControl ν ρ β C ∧
  (∀ t : ℝ, 0 < t → t ≤ 1 →
    t^β/C ≤ gaugeEnvelope ν ρ t ∧ gaugeEnvelope ν ρ t ≤ D*t^((1:ℝ)/3)) ∧
  ∀ i, NearRecord ν ρ i → p ≤ (ν : Measure RationalField).real
    (belowOrigin i (-c*gaugeEnvelope ν ρ (stepSize i)))

theorem MomentLimit.gauge_estimates (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hβ : 1/2 < β) : GaugeEstimates ν ρ β := by
  obtain ⟨C,hC,h⟩ := gauge_ratio_power hρ hr hβ
  obtain ⟨D,hD,hh⟩ := gaugeEnvelope_upper hν hr
  obtain ⟨c,p,hc,hp,hg⟩ := near_record_negative hρ hr
  exact ⟨C,D,c,p,hC,hD,hc,hp,h _ hν,fun t ht ht' =>
    ⟨(h _ hν).lower hν hr hC ht ht',hh t ht ht'⟩,hg _ hν⟩

end FPP3
