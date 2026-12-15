module

public import FPP3.Braids.RowVariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Power comparison for long durations in the new units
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

theorem log_cost (hs : 1 ≤ s) (hβ : 1/2 < β) :
    log s+32 ≤ ((β-1/2)⁻¹ + 32)*s^(β-1/2) := by
  have he := sub_pos.mpr hβ
  have hs' := zero_lt_one.trans_le hs
  have hu := Real.log_le_sub_one_of_pos (Real.rpow_pos_of_pos hs' (β-1/2))
  rw [Real.log_rpow hs'] at hu
  have hh : log s ≤ (β-1/2)⁻¹ * s^(β-1/2) := by
    rw [← div_eq_inv_mul,le_div_iff₀ he]
    linarith only [hu]
  rw [add_mul]
  linarith only [hh,Real.one_le_rpow hs he.le]

theorem log_cost_sq (hs : 1 ≤ s) (hβ : 1/2 < β) :
    s*(log s+32)^2 ≤ ((β-1/2)⁻¹ + 32)^2 * (s^β)^2 := by
  have he := Real.log_nonneg hs
  have hs' := zero_lt_one.trans_le hs
  refine (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity)
    (log_cost hs hβ) 2) hs'.le).trans_eq ?_
  rw [mul_pow,← Real.rpow_mul_natCast hs'.le,← Real.rpow_mul_natCast hs'.le]
  push_cast
  rw [show (β-1/2)*2 = β*2-1 by ring,Real.rpow_sub hs',Real.rpow_one]
  field_simp

theorem long_variance (hρ : 0 < ρ) (hr : ρ ≤ 1) (hβ : 1/2 < β) :
    ∃ C : ℝ, 0 < C ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ i, 1 ≤ stepSize i →
        variance (rationalOrigin i) (ν : Measure RationalField) ≤ C*((stepSize i)^β)^2 := by
  obtain ⟨C,hC,hh⟩ := partition_variance hρ hr
  have he := sub_pos.mpr hβ
  have hβ' : 0 ≤ β := by linarith
  refine ⟨C*((β-1/2)⁻¹ + 32)^2*((2:ℝ)^β)^2,by positivity,?_⟩
  intro ν hν i hi
  let N := ⌈stepSize i⌉₊
  have hn : stepSize i ≤ N := Nat.le_ceil _
  have hs := stepSize_pos i
  have hn' : (N:ℝ) ≤ 2*stepSize i :=
    (Nat.ceil_lt_add_one hs.le).le.trans (by linarith)
  refine (hh ν hν i N hn).trans ?_
  rw [mul_assoc C]
  have hg := Real.rpow_le_rpow (hs.le.trans hn) hn' hβ'
  rw [Real.mul_rpow (by norm_num) hs.le] at hg
  refine (mul_le_mul_of_nonneg_left (log_cost_sq (hi.trans hn) hβ) hC.le).trans ?_
  refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by positivity) hg 2) (sq_nonneg _)) hC.le).trans_eq ?_
  ring

end FPP3
