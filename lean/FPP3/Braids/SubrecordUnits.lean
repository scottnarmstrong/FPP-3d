module

public import FPP3.Braids.DurationPacking
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Price and width in the units of a larger near-record step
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

theorem gaugeChange_le_one (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (he : η ≤ ρ) (hi : stepSize i ≤ 1) (ht : stepSize j' ≤ stepSize i) :
    gaugeChange ν ρ η i j' ≤ 1 := by
  have hs := stepSize_pos j'
  have hg := gaugeEnvelope_pos hν hr (stepSize_pos i) hi
  have hh := gaugeEnvelope_pos hν hr hs (ht.trans hi)
  have hl := Real.one_le_rpow ((one_le_div hs).mpr ht) hρ.le
  exact (div_le_one hg).mpr ((gaugeExponent_mono hν hr he hs (ht.trans hi)).trans
    ((le_mul_of_one_le_left hh.le hl).trans (gaugeEnvelope_ratio hν hr hs ht hi)))

theorem subrecord_cost (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (he : η ≤ ρ) (hC : 1 ≤ C) (h : GaugeRatioControl ν η β C)
    (hi : NearRecord ν ρ i) (ht : stepSize j' ≤ stepSize i) (hK : 0 < K) :
    gaugeChange ν ρ η i j' * (-K) ≤
      -(K/(2*C))*((stepRatio i j'):ℝ)^β := by
  have hs := stepSize_pos j'
  have hg := gaugeEnvelope_pos hν hr (stepSize_pos i) hi.1
  have hl := subrecord_price_lower hν hr he h hi hs ht
  have hp := zero_lt_one.trans_le hC
  rw [stepRatio_real,gaugeChange]
  field_simp
  linarith only [hl]

theorem subrecord_width (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (he : η ≤ ρ) (hi : stepSize i ≤ 1) (ht : stepSize j' ≤ stepSize i)
    (hd : (stepRatio i j' : ℝ) ≤ v) (hB : 0 < B) (hv : v*B^2 ≤ 1) :
    √((stepRatio i j' : ℝ)*gaugeChange ν ρ η i j') * B ≤ 1 := by
  have hr' : 0 < (stepRatio i j' : ℝ) := by exact_mod_cast stepRatio_pos i j'
  have hg := gaugeChange_pos hν hr (he.trans hr) hi (ht.trans hi)
  have hu := gaugeChange_le_one hν hρ hr he hi ht
  have hl := (mul_le_of_le_one_right hr'.le hu).trans hd
  have hs := (mul_le_mul_of_nonneg_right hl (sq_nonneg B)).trans hv
  rw [← Real.sqrt_sq hB.le,← Real.sqrt_mul (by positivity)]
  exact (Real.sqrt_le_sqrt hs).trans_eq Real.sqrt_one

end FPP3
