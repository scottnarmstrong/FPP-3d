module

public import FPP3.Braids.SubrecordPrices
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial lower bound on the next available subrecord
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

theorem power_balance (hv : 0 < v) (hs : 0 < s) (ht : 0 < t)
    (ρ η : ℝ) :
    (v*t/s)^η * (s/t)^ρ = v^η * (s/t)^(ρ-η) := by
  rw [Real.div_rpow (by positivity) hs.le,Real.mul_rpow hv.le ht.le,
    Real.div_rpow hs.le ht.le,Real.rpow_sub (by positivity),
    Real.div_rpow hs.le ht.le,Real.div_rpow hs.le ht.le]
  field_simp

theorem subrecord_duration_power (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (he : η ≤ ρ) (h : GaugeRatioControl ν η β C) (hC : 1 ≤ C)
    (hi : NearRecord ν ρ i) (hv : 0 < v) (hv' : v ≤ 1) :
    ∃ j : RationalStep, NearRecord ν η j ∧ stepSize j ≤ v*stepSize i ∧
      v^(β-η) ≤ (4*C)*(stepSize j / stepSize i)^(ρ-η) := by
  have ht := stepSize_pos i
  have hs := mul_pos hv ht
  have hst := mul_le_of_le_one_left ht.le hv'
  obtain ⟨j,hj,hj',hg⟩ := near_record hν (he.trans hr) hs (hst.trans hi.1)
  have hu := stepSize_pos j
  have hl := subrecord_price_lower hν hr he h hi hs hst
  rw [mul_div_cancel_right₀ _ ht.ne'] at hl
  have hu' := short_gauge hν hr (hj.trans hst) hi.1
  have hh := hg.trans (mul_le_mul_of_nonneg_left hu' (by positivity))
  have hk := zero_lt_one.trans_le hC
  have ha := hl.trans (mul_le_mul_of_nonneg_left hh (by positivity))
  refine ⟨j,hj',hj,?_⟩
  have hp := gaugeEnvelope_pos hν hr ht hi.1
  have hb := congrArg (fun z => 4*C*z * gaugeEnvelope ν ρ (stepSize i))
    (power_balance hv hu ht ρ η)
  have hc : v^β ≤ 4*C*(v^η*(stepSize j/stepSize i)^(ρ-η)) := by
    refine le_of_mul_le_mul_right ?_ hp
    linarith only [ha,hb]
  rw [Real.rpow_sub hv,div_le_iff₀ (by positivity)]
  exact hc.trans_eq (by ring)

theorem subrecord_duration (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (he : η < ρ) (h : GaugeRatioControl ν η β C) (hC : 1 ≤ C)
    (hi : NearRecord ν ρ i) (hv : 0 < v) (hv' : v ≤ 1) :
    ∃ j : RationalStep, NearRecord ν η j ∧ stepSize j ≤ v*stepSize i ∧
      (v^(β-η)/(4*C))^(ρ-η)⁻¹ ≤ stepSize j / stepSize i := by
  obtain ⟨j,hj,hj',hh⟩ := subrecord_duration_power hν hr he.le h hC hi hv hv'
  have hu := zero_lt_one.trans_le hC
  have ht := stepSize_pos i
  have hs := stepSize_pos j
  have h₀ := sub_pos.mpr he
  refine ⟨j,hj,hj',?_⟩
  have hh' := (div_le_iff₀ (by positivity)).mpr (hh.trans_eq (mul_comm _ _))
  exact (Real.rpow_le_rpow (by positivity) hh' (inv_pos.mpr h₀).le).trans_eq
    (Real.rpow_rpow_inv (by positivity) h₀.ne')

end FPP3
