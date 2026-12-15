module

public import FPP3.Braids.GaugeEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rational near-maximizers and the exact short-step scale comparison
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

def NearRecord (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (i : RationalStep) : Prop :=
  stepSize i ≤ 1 ∧ gaugeEnvelope ν ρ (stepSize i) ≤ 2*originGauge ν i

theorem near_record (hν : MomentLimit ν) (hρ : ρ ≤ 1/3) (ht : 0 < t) (ht' : t ≤ 1) :
    ∃ i : RationalStep, stepSize i ≤ t ∧ NearRecord ν ρ i ∧
      gaugeEnvelope ν ρ t ≤ 2*(t / stepSize i)^ρ * originGauge ν i := by
  have hh : 0 < sSup (gaugeRange ν ρ t) := by
    obtain ⟨i,hi⟩ := step_below ht
    exact (gaugeRatio_pos hν ρ i).trans_le
      (le_csSup (gaugeRange_bdd hν hρ ht') ⟨i,hi,rfl⟩)
  obtain ⟨_,⟨i,hi,rfl⟩,he⟩ := exists_lt_of_lt_csSup (gaugeRange_nonempty ν ρ ht) (half_lt_self hh)
  change stepSize i ≤ t at hi
  have he' : sSup (gaugeRange ν ρ t) ≤ 2*gaugeRatio ν ρ i := by linarith only [he]
  have hs := stepSize_pos i
  have hm := csSup_le_csSup (gaugeRange_bdd hν hρ ht') (gaugeRange_nonempty ν ρ hs)
    (show gaugeRange ν ρ (stepSize i) ⊆ gaugeRange ν ρ t from
      image_mono (fun _ h => le_trans h hi))
  refine ⟨i,hi,⟨hi.trans ht',?_⟩,?_⟩
  · have hz := Real.rpow_pos_of_pos hs ρ
    refine (mul_le_mul_of_nonneg_left (hm.trans he') hz.le).trans_eq ?_
    unfold gaugeRatio
    field_simp
  · refine (mul_le_mul_of_nonneg_left he' (Real.rpow_pos_of_pos ht ρ).le).trans_eq ?_
    rw [Real.div_rpow ht.le hs.le,gaugeRatio]
    ring

theorem nearRecord_exponential (hν : MomentLimit ν) (h : NearRecord ν ρ i) (hρ : ρ ≤ 1/3) :
    2 ≤ originRay ν i (2 / gaugeEnvelope ν ρ (stepSize i)) := by
  obtain ⟨hg,he⟩ := originGauge_exact hν i
  have hh := gaugeEnvelope_pos hν hρ (stepSize_pos i) h.1
  refine he.symm.trans_le ?_
  apply (originRay_strict hν i).monotoneOn (inv_nonneg.mpr hg.le)
    (show 0 ≤ 2 / gaugeEnvelope ν ρ (stepSize i) by positivity)
  rw [inv_eq_one_div,div_le_div_iff₀ hg hh,one_mul]
  exact h.2

theorem short_gauge (hν : MomentLimit ν) (hρ : ρ ≤ 1/3)
    (hi : stepSize i ≤ t) (ht : t ≤ 1) :
    originGauge ν i ≤ gaugeEnvelope ν ρ t * (stepSize i/t)^ρ := by
  have hs := stepSize_pos i
  have ht' := hs.trans_le hi
  have hh := gaugeEnvelope_lower hν hρ hi ht
  have he := mul_le_mul_of_nonneg_right hh
    (Real.rpow_pos_of_pos (div_pos hs ht') ρ).le
  refine le_trans ?_ he
  rw [mul_right_comm,← Real.mul_rpow (by positivity) (by positivity),
    show t / stepSize i * (stepSize i/t) = 1 by field_simp,Real.one_rpow,one_mul]

theorem short_origin_os (hν : MomentLimit ν) (hρ : ρ ≤ 1/3)
    (hi : stepSize i ≤ t) (ht : t ≤ 1) :
    IsotropicVariance.Cited.IsOs (ν : Measure RationalField) 1
      (gaugeEnvelope ν ρ t * (stepSize i/t)^ρ) (fun X => |rationalOrigin i X|) := by
  have hs := stepSize_pos i
  have ht' := hs.trans_le hi
  have he := gaugeEnvelope_pos hν hρ ht' ht
  exact (originGauge_le_iff_os hν i (by positivity)).mp (short_gauge hν hρ hi ht)

end FPP3
