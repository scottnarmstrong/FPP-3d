module

public import FPP3.Braids.ScaledVariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison at near records with arbitrary smaller real times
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

theorem gaugeEnvelope_mono (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hs : 0 < s) (hst : s ≤ t) (ht : t ≤ 1) :
    gaugeEnvelope ν ρ s ≤ gaugeEnvelope ν ρ t :=
  (le_mul_of_one_le_left (gaugeEnvelope_pos hν hr hs (hst.trans ht)).le
    (Real.one_le_rpow ((one_le_div hs).mpr hst) hρ.le)).trans
      (gaugeEnvelope_ratio hν hr hs hst ht)

theorem near_record_ratio (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hβ : 1/2 < β) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ (s : ℝ) (i : RationalStep), 0 < s → s ≤ stepSize i → NearRecord ν ρ i →
        gaugeEnvelope ν ρ (stepSize i) ≤ C*((stepSize i / s)^β * gaugeEnvelope ν ρ s) := by
  obtain ⟨K,hK,hh⟩ := near_record_rational_ratio hρ hr hβ
  refine ⟨max 1 (K*2^β),le_max_left _ _,?_⟩
  intro ν hν s i hs hsi hi
  obtain ⟨u,hu,hu'⟩ := exists_rat_btwn (half_lt_self hs)
  have hu₀ := (half_pos hs).trans hu
  have he := hh ν hν u i (by exact_mod_cast hu₀) (hu'.le.trans hsi) hi
  have ht := stepSize_pos i
  have hg := gaugeEnvelope_mono hν hρ hr hu₀ hu'.le (hsi.trans hi.1)
  have hp := gaugeEnvelope_pos hν hr hu₀ ((hu'.le.trans hsi).trans hi.1)
  have hf : stepSize i/u ≤ 2*(stepSize i/s) := by
    field_simp
    linarith only [hu]
  have hk := Real.rpow_le_rpow (by positivity) hf (by linarith : 0 ≤ β)
  rw [Real.mul_rpow (by norm_num) (by positivity)] at hk
  have h₁ := mul_le_mul hk hg hp.le (by positivity)
  have h₂ := mul_le_mul_of_nonneg_left h₁ hK.le
  rw [mul_assoc ((2:ℝ)^β),← mul_assoc K ((2:ℝ)^β)] at h₂
  exact he.trans (h₂.trans (mul_le_mul_of_nonneg_right (le_max_right _ _)
    (mul_nonneg (by positivity) (hp.le.trans hg))))

theorem power_factors (hs : 0 < s) (ht : 0 < t) (hu : 0 < H)
    (hut : H ≤ t) (hr : ρ ≤ β) :
    (t/H)^ρ * (H/s)^β ≤ (t/s)^β := by
  refine (mul_le_mul_of_nonneg_right
    (Real.rpow_le_rpow_of_exponent_le ((one_le_div hu).mpr hut) hr)
    (by positivity : 0 ≤ (H/s)^β)).trans_eq ?_
  rw [← Real.mul_rpow (by positivity) (by positivity),div_mul_div_cancel₀ hu.ne']

end FPP3
