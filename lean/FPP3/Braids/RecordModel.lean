module

public import FPP3.Braids.ScaledModel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Normalization in the units of any rational near-maximizer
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

noncomputable def scaleLaw (ν : ProbabilityMeasure RationalField) (ρ : ℝ)
    (i : RationalStep) : ProbabilityMeasure RationalField :=
  stretchLaw ν (sub_pos.mpr i.property) (√(stepSize i * gaugeEnvelope ν ρ (stepSize i)))
    (gaugeEnvelope ν ρ (stepSize i))

theorem stepSize_rat (i : RationalStep) : ((i.val.2-i.val.1 : ℚ):ℝ) = stepSize i := by
  rw [Rat.cast_sub]
  rfl

theorem scale_model_step (hν : MomentLimit ν) (hρ : ρ ≤ 1/3) (hi : stepSize i ≤ 1) :
    ScaledModel (scaleLaw ν ρ i) ρ := by
  have hh := scaled_model hν hρ (sub_pos.mpr i.property) ((stepSize_rat i).trans_le hi)
  rwa [stepSize_rat] at hh

theorem stretch_unit (i : RationalStep) :
    translateStep i.val.1 (stretchStep (sub_pos.mpr i.property) unitStep) = i := by
  apply Subtype.ext
  change ((i.val.2-i.val.1)*0+i.val.1,(i.val.2-i.val.1)*1+i.val.1) = i.val
  simp

theorem scale_originRay (hν : MomentLimit ν) (hρ : ρ ≤ 1/3)
    (hi : stepSize i ≤ 1) (R : ℝ) :
    originRay (scaleLaw ν ρ i) unitStep R =
    originRay ν i (R / gaugeEnvelope ν ρ (stepSize i)) := by
  have hQ := gaugeEnvelope_pos hν hρ (stepSize_pos i) hi
  rw [scaleLaw,stretch_originRay _ _ _ hQ,← originRay_translate hν.1.1.2.2.2.1 i.val.1,
    stretch_unit]

def RecordModel (ν : ProbabilityMeasure RationalField) (ρ : ℝ) : Prop :=
  ScaledModel ν ρ ∧ 2 ≤ originRay ν unitStep 2

theorem near_record_model (hν : MomentLimit ν) (hρ : ρ ≤ 1/3) (hi : NearRecord ν ρ i) :
    RecordModel (scaleLaw ν ρ i) ρ := by
  refine ⟨scale_model_step hν hρ hi.1,?_⟩
  rw [scale_originRay hν hρ hi.1]
  exact nearRecord_exponential hν hi hρ


theorem scale_belowOrigin (hν : MomentLimit ν) (hρ : ρ ≤ 1/3)
    (hi : stepSize i ≤ 1) (v : ℝ) :
    (scaleLaw ν ρ i : Measure RationalField) (belowOrigin unitStep v) =
    (ν : Measure RationalField) (belowOrigin i (v*gaugeEnvelope ν ρ (stepSize i))) := by
  let Q := gaugeEnvelope ν ρ (stepSize i)
  let W := √(stepSize i * Q)
  have hQ : 0 < Q := gaugeEnvelope_pos hν hρ (stepSize_pos i) hi
  have hW : 0 < W := Real.sqrt_pos.mpr (mul_pos (stepSize_pos i) hQ)
  have h := belowOrigin_translate hν.1.1.2.2.2.1 (stretchStep (sub_pos.mpr i.property) unitStep)
    i.val.1 (v*Q)
  rw [stretch_unit] at h
  refine Eq.trans ?_ h.symm
  rw [scaleLaw,stretchLaw_apply ν _ hW hQ]
  congr 1
  ext X
  change rationalOrigin unitStep (stretchField (sub_pos.mpr i.property) W Q X) < v ↔
    rationalOrigin (stretchStep (sub_pos.mpr i.property) unitStep) X < v*Q
  rw [stretch_origin,div_lt_iff₀ hQ]

end FPP3
