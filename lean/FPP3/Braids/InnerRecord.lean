module

public import FPP3.Braids.AdjustmentFractions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A smaller record with both a time gain and a price gain
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}


def InnerRecord (ν : ProbabilityMeasure RationalField) (i j : RationalStep) (T : ℝ) : Prop :=
  NearRecord ν (1/5) i ∧ NearRecord ν (1/10) j ∧ 0 ≤ T ∧
  exp (-(6*T)) ≤ stepSize j / stepSize i ∧ stepSize j / stepSize i ≤ exp (-T) ∧
  gaugeEnvelope ν (1/10) (stepSize j) ≤ exp (-(T/5)) * gaugeEnvelope ν (1/5) (stepSize i) ∧
  stepSize j / stepSize i * gaugeEnvelope ν (1/5) (stepSize i) ≤
    exp (-(T/5)) * gaugeEnvelope ν (1/10) (stepSize j)

theorem inner_record : ∀ᶠ T : ℝ in atTop,
    ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
    ∀ i, NearRecord ν (1/5) i → ∃ j, InnerRecord ν i j T := by
  obtain ⟨C,hC,hh⟩ := gauge_ratio_power (by norm_num : (0:ℝ) < 1/10)
    (by norm_num) (by norm_num : (1:ℝ)/2 < 3/5)
  filter_upwards [eventually_ge_atTop (40*C)] with T ht
  have ht' : 0 ≤ T := by linarith only [ht,hC]
  have h₀ : 4*C ≤ exp (T/10) := by linarith only [ht,Real.add_one_le_exp (T/10)]
  have he : exp (-T) ≤ 1 := exp_le_one_iff.mpr (by linarith only [ht'])
  intro ν hν i hi
  obtain ⟨j,hj,hj',hu⟩ := subrecord_duration_power hν (by norm_num)
    (by norm_num) (hh ν hν) hC hi (exp_pos _) he
  have hs := stepSize_pos i
  have hsj := stepSize_pos j
  have hZ := div_pos hsj hs
  have hz := (div_le_iff₀ hs).mpr hj'
  have hst := hj'.trans (mul_le_of_le_one_left hs.le he)
  have h₁ := gaugeEnvelope_pos hν (by norm_num : (1:ℝ)/5 ≤ 1/3) hs hi.1
  have h₂ := gaugeEnvelope_pos hν (by norm_num : (1:ℝ)/10 ≤ 1/3) hsj hj.1
  have h₃ := subrecord_price_lower hν (by norm_num) (by norm_num) (hh ν hν) hi hsj hst
  refine ⟨j,hi,hj,ht',adjustment_duration h₀ hC hZ hu,hz,?_,
    adjustment_price h₀ ht' hZ hz h₁ h₂ h₃⟩
  have h₄ := gaugeExponent_mono hν (by norm_num : (1:ℝ)/5 ≤ 1/3)
    (by norm_num : (1:ℝ)/10 ≤ 1/5) hsj hj.1
  have h₅ := gauge_at_fraction hν (by norm_num : (1:ℝ)/5 ≤ 1/3) hsj hst hi.1
  apply (h₄.trans h₅).trans
  refine mul_le_mul_of_nonneg_right ?_ h₁.le
  apply (Real.rpow_le_rpow hZ.le hz (by norm_num : (0:ℝ) ≤ 1/5)).trans
  rw [← Real.exp_mul,show -T*(1/5) = -(T/5) by ring]

end FPP3
