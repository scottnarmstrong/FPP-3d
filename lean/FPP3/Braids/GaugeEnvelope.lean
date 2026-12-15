module

public import FPP3.Braids.GaugeBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The weighted upper envelope of rational point scales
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

noncomputable def gaugeRatio (ν : ProbabilityMeasure RationalField) (ρ : ℝ)
    (i : RationalStep) : ℝ :=
  originGauge ν i / (stepSize i)^ρ

def gaugeRange (ν : ProbabilityMeasure RationalField) (ρ t : ℝ) : Set ℝ :=
  gaugeRatio ν ρ '' {i | stepSize i ≤ t}

noncomputable def gaugeEnvelope (ν : ProbabilityMeasure RationalField) (ρ t : ℝ) : ℝ :=
  t^ρ * sSup (gaugeRange ν ρ t)

theorem step_below (ht : 0 < t) : ∃ i, stepSize i ≤ t := by
  obtain ⟨q,hq,hq'⟩ := exists_rat_btwn ht
  have he : (0:ℚ) < q := by exact_mod_cast hq
  exact ⟨rationalStep 0 q he,by simpa only [stepSize,stepEnd,stepStart,rationalStep,
    Rat.cast_zero,sub_zero] using hq'.le⟩

theorem gaugeRange_nonempty (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (ht : 0 < t) :
    (gaugeRange ν ρ t).Nonempty := by
  obtain ⟨i,hi⟩ := step_below ht
  exact ⟨_,i,hi,rfl⟩

theorem gaugeRatio_pos (hν : MomentLimit ν) (ρ : ℝ) (i : RationalStep) :
    0 < gaugeRatio ν ρ i :=
  div_pos (originGauge_exact hν i).1 (Real.rpow_pos_of_pos (stepSize_pos i) _)

theorem gaugeRange_bound (hν : MomentLimit ν) (hρ : ρ ≤ 1/3) :
    ∃ C : ℝ, 0 < C ∧ ∀ t : ℝ, t ≤ 1 → C*t^((1:ℝ)/3-ρ) ∈ upperBounds (gaugeRange ν ρ t) := by
  obtain ⟨C,hC,hh⟩ := originGauge_upper hν
  refine ⟨C,hC,?_⟩
  rintro t ht _ ⟨i,hi,rfl⟩
  change stepSize i ≤ t at hi
  have hs := stepSize_pos i
  calc
    gaugeRatio ν ρ i ≤ (C * (stepSize i)^((1:ℝ)/3)) / (stepSize i)^ρ :=
      div_le_div_of_nonneg_right (hh i (hi.trans ht)) (by positivity)
    _ = C*(stepSize i)^((1:ℝ)/3-ρ) := by rw [Real.rpow_sub hs,← mul_div_assoc]
    _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hs.le hi (sub_nonneg.mpr hρ)) hC.le

theorem gaugeRange_bdd (hν : MomentLimit ν) (hρ : ρ ≤ 1/3) (ht : t ≤ 1) :
    BddAbove (gaugeRange ν ρ t) := by
  obtain ⟨_,_,hh⟩ := gaugeRange_bound hν hρ
  exact ⟨_,hh t ht⟩


theorem gaugeEnvelope_pos (hν : MomentLimit ν) (hρ : ρ ≤ 1/3) (ht : 0 < t) (ht' : t ≤ 1) :
    0 < gaugeEnvelope ν ρ t := by
  obtain ⟨i,hi⟩ := step_below ht
  exact mul_pos (Real.rpow_pos_of_pos ht ρ) ((gaugeRatio_pos hν ρ i).trans_le
    (le_csSup (gaugeRange_bdd hν hρ ht') ⟨i,hi,rfl⟩))

theorem gaugeEnvelope_upper (hν : MomentLimit ν) (hρ : ρ ≤ 1/3) :
    ∃ C : ℝ, 0 < C ∧ ∀ t : ℝ, 0 < t → t ≤ 1 →
      gaugeEnvelope ν ρ t ≤ C*t^((1:ℝ)/3) := by
  obtain ⟨C,hC,hh⟩ := gaugeRange_bound hν hρ
  refine ⟨C,hC,?_⟩
  intro t ht ht'
  refine (mul_le_mul_of_nonneg_left (csSup_le (gaugeRange_nonempty ν ρ ht) (hh t ht'))
    (Real.rpow_pos_of_pos ht ρ).le).trans_eq ?_
  rw [mul_left_comm,← Real.rpow_add ht,show ρ + ((1:ℝ)/3-ρ) = 1/3 by ring]

theorem gaugeEnvelope_lower (hν : MomentLimit ν) (hρ : ρ ≤ 1/3)
    (hi : stepSize i ≤ t) (ht : t ≤ 1) :
    (t / stepSize i)^ρ * originGauge ν i ≤ gaugeEnvelope ν ρ t := by
  have hs := stepSize_pos i
  have ht' := hs.trans_le hi
  have hh : gaugeRatio ν ρ i ≤ sSup (gaugeRange ν ρ t) :=
    le_csSup (gaugeRange_bdd hν hρ ht) ⟨i,hi,rfl⟩
  rw [Real.div_rpow ht'.le hs.le]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hh (Real.rpow_pos_of_pos ht' ρ).le)
  exact le_of_eq (by unfold gaugeRatio; ring)

theorem originGauge_le_envelope (hν : MomentLimit ν) (hρ : ρ ≤ 1/3)
    (hi : stepSize i ≤ 1) :
    originGauge ν i ≤ gaugeEnvelope ν ρ (stepSize i) := by
  simpa only [div_self (stepSize_pos i).ne',Real.one_rpow,one_mul] using
    gaugeEnvelope_lower hν hρ (le_rfl : stepSize i ≤ stepSize i) hi

theorem gaugeEnvelope_ratio (hν : MomentLimit ν) (hρ : ρ ≤ 1/3)
    (hs : 0 < s) (hst : s ≤ t) (ht : t ≤ 1) :
    (t/s)^ρ * gaugeEnvelope ν ρ s ≤ gaugeEnvelope ν ρ t := by
  have ht' := hs.trans_le hst
  have he : gaugeRange ν ρ s ⊆ gaugeRange ν ρ t :=
    image_mono (fun _ hi => le_trans hi hst)
  have hh := csSup_le_csSup (gaugeRange_bdd hν hρ ht) (gaugeRange_nonempty ν ρ hs) he
  rw [gaugeEnvelope,gaugeEnvelope,Real.div_rpow ht'.le hs.le,← mul_assoc,
    div_mul_cancel₀ _ (Real.rpow_pos_of_pos hs ρ).ne']
  exact mul_le_mul_of_nonneg_left hh (Real.rpow_pos_of_pos ht' ρ).le

end FPP3
