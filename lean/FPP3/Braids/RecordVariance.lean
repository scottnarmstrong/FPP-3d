module

public import FPP3.Braids.RecordNegative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform lower variance at all rational near records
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
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {F G : RationalField → ℝ}

theorem variance_lower_tail (hc : 0 < K) (hm : MemLp (rationalOrigin i) 2 (ν : Measure RationalField))
    (hμ : 0 ≤ ∫ X, rationalOrigin i X ∂(ν : Measure RationalField))
    (hp : v ≤ (ν : Measure RationalField).real (belowOrigin i (-K))) :
    v * K^2 ≤ variance (rationalOrigin i) (ν : Measure RationalField) := by
  have hh : 0 ≤ variance (rationalOrigin i) (ν : Measure RationalField) / K^2 :=
    div_nonneg (variance_nonneg _ _) (sq_nonneg K)
  apply (le_div_iff₀ (sq_pos_of_pos hc)).mp
  refine hp.trans (ENNReal.toReal_le_of_le_ofReal hh
    ((measure_mono ?_).trans (meas_ge_le_variance_div_sq hm hc)))
  intro X hx
  change rationalOrigin i X < -K at hx
  change K ≤ |rationalOrigin i X - ∫ Y, rationalOrigin i Y ∂(ν : Measure RationalField)|
  refine le_trans ?_ (neg_le_abs _)
  linarith only [hx,hμ]

theorem record_variance_lower (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ c : ℝ, 0 < c ∧ ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
      c ≤ variance (rationalOrigin unitStep) (ν : Measure RationalField) := by
  obtain ⟨c,p,hc,hp,hh⟩ := record_negative hρ hr
  refine ⟨p*c^2,by positivity,?_⟩
  intro ν hν
  exact variance_lower_tail hc (hν.1.2.2.2.2.2.1.memLp _) (hν.1.2.2.2.2.2.2.1 _)
    (hh _ hν)

theorem near_record_negative (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ c p : ℝ, 0 < c ∧ 0 < p ∧ ∀ ν : ProbabilityMeasure RationalField,
      MomentLimit ν → ∀ i, NearRecord ν ρ i →
        p ≤ (ν : Measure RationalField).real
          (belowOrigin i (-c*gaugeEnvelope ν ρ (stepSize i))) := by
  obtain ⟨c,p,hc,hp,hh⟩ := record_negative hρ (by linarith)
  refine ⟨c,p,hc,hp,?_⟩
  intro ν hν i hi
  have hg := hh _ (near_record_model hν hr hi)
  rwa [measureReal_def,scale_belowOrigin hν hr hi.1] at hg

theorem near_record_variance_lower (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ c : ℝ, 0 < c ∧ ∀ ν : ProbabilityMeasure RationalField,
      MomentLimit ν → ∀ i, NearRecord ν ρ i →
        c * (gaugeEnvelope ν ρ (stepSize i))^2 ≤
          variance (rationalOrigin i) (ν : Measure RationalField) := by
  obtain ⟨c,p,hc,hp,hh⟩ := near_record_negative hρ hr
  refine ⟨p*c^2,by positivity,?_⟩
  intro ν hν i hi
  have he := hh ν hν i hi
  rw [neg_mul] at he
  have hg := gaugeEnvelope_pos hν hr (stepSize_pos i) hi.1
  rw [mul_assoc,← mul_pow]
  exact variance_lower_tail (mul_pos hc hg) (hν.2.memLp i) (hν.1.1.origin_mean i) he

end FPP3
