module

public import FPP3.Braids.GaugeSize
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cost comparison between records for two exponents
-/

public section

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

theorem gaugeExponent_mono (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (he : η ≤ ρ) (ht : 0 < t) (ht' : t ≤ 1) :
    gaugeEnvelope ν η t ≤ gaugeEnvelope ν ρ t := by
  have hh (i : RationalStep) (hi : stepSize i ≤ t) :
      gaugeRatio ν η i ≤ gaugeEnvelope ν ρ t / t^η := by
    have hs := stepSize_pos i
    rw [le_div_iff₀ (by positivity)]
    have hg := Real.rpow_le_rpow_of_exponent_le ((one_le_div hs).mpr hi) he
    refine le_trans ?_ ((mul_le_mul_of_nonneg_right hg
      (originGauge_exact hν i).1.le).trans (gaugeEnvelope_lower hν hr hi ht'))
    rw [Real.div_rpow ht.le hs.le,gaugeRatio]
    exact le_of_eq (by ring)
  have he' : sSup (gaugeRange ν η t) ≤ gaugeEnvelope ν ρ t / t^η := by
    refine csSup_le (gaugeRange_nonempty ν η ht) ?_
    rintro _ ⟨i,hi,rfl⟩
    exact hh i hi
  exact (mul_le_mul_of_nonneg_left he' (by positivity : 0 ≤ t^η)).trans_eq
    (mul_div_cancel₀ _ (by positivity))

theorem NearRecord.smaller_exponent (h : NearRecord ν ρ i)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (he : η ≤ ρ) :
    NearRecord ν η i :=
  ⟨h.1,(gaugeExponent_mono hν hr he (stepSize_pos i) h.1).trans h.2⟩

theorem subrecord_price_lower (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (he : η ≤ ρ) (h : GaugeRatioControl ν η β C)
    (hi : NearRecord ν ρ i) (hs : 0 < s) (ht : s ≤ stepSize i) :
    (s/stepSize i)^β * gaugeEnvelope ν ρ (stepSize i) ≤ 2*C*gaugeEnvelope ν η s := by
  have hh := (originGauge_le_envelope hν (he.trans hr) hi.1).trans
    (h s _ hs ht hi.1).2
  have hu := stepSize_pos i
  have hg := mul_le_mul_of_nonneg_left (hi.2.trans
    (mul_le_mul_of_nonneg_left hh (by norm_num : (0:ℝ) ≤ 2)))
    (by positivity : 0 ≤ (s/stepSize i)^β)
  refine hg.trans_eq ?_
  rw [Real.div_rpow hs.le hu.le,Real.div_rpow hu.le hs.le]
  field_simp

theorem subrecord_price_upper (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (hi : NearRecord ν ρ i) (hj : NearRecord ν η j') (ht : stepSize j' ≤ stepSize i) :
    gaugeEnvelope ν η (stepSize j') ≤
      2 * (stepSize j'/stepSize i)^ρ * gaugeEnvelope ν ρ (stepSize i) := by
  refine hj.2.trans ((mul_le_mul_of_nonneg_left (short_gauge hν hr ht hi.1)
    (by norm_num : (0:ℝ) ≤ 2)).trans_eq ?_)
  ring

end FPP3
