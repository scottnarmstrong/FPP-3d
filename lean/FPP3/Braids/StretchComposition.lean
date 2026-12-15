module

public import FPP3.Braids.SubrecordDuration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing units twice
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}

theorem stretchField_comp (ha : 0 < a) (hb : 0 < b) (hu : 0 < u)
    (ht : a*b = u) (W Q B D : ℝ) :
    stretchField hb B D ∘ stretchField ha W Q = stretchField hu (W*B) (Q*D) := by
  funext X i
  apply ContinuousMap.ext
  rintro ⟨x,y⟩
  have he : stretchStep ha (stretchStep hb i) = stretchStep hu i := by
    apply Subtype.ext
    change (a*(b*i.val.1),a*(b*i.val.2)) = (u*i.val.1,u*i.val.2)
    rw [← mul_assoc,← mul_assoc,ht]
  rw [Function.comp_apply,stretchField_eval,stretchField_eval,stretchField_eval,he,
    smul_smul,smul_smul,div_div]

theorem stretchLaw_comp (ha : 0 < a) (hb : 0 < b) (hu : 0 < u)
    (ht : a*b = u) (W Q B D : ℝ) (ν : ProbabilityMeasure RationalField) :
    stretchLaw (stretchLaw ν ha W Q) hb B D = stretchLaw ν hu (W*B) (Q*D) := by
  apply ProbabilityMeasure.toMeasure_injective
  have hh := ((stretch_preserving (stretchLaw ν ha W Q) hb B D).comp
    (stretch_preserving ν ha W Q)).map_eq
  rw [stretchField_comp ha hb hu ht] at hh
  exact hh.symm

def stepRatio (i j : RationalStep) : ℚ := (j.val.2-j.val.1)/(i.val.2-i.val.1)

theorem stepRatio_pos (i j : RationalStep) : 0 < stepRatio i j :=
  div_pos (sub_pos.mpr j.property) (sub_pos.mpr i.property)

theorem stepRatio_real (i j : RationalStep) :
    ((stepRatio i j):ℝ) = stepSize j / stepSize i := by
  rw [stepRatio,Rat.cast_div,stepSize_rat,stepSize_rat]

noncomputable def gaugeChange (ν : ProbabilityMeasure RationalField)
    (ρ η : ℝ) (i j : RationalStep) : ℝ :=
  gaugeEnvelope ν η (stepSize j) / gaugeEnvelope ν ρ (stepSize i)

theorem gaugeChange_pos (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (he : η ≤ 1/3)
    (hi : stepSize i ≤ 1) (hj : stepSize j' ≤ 1) :
    0 < gaugeChange ν ρ η i j' :=
  div_pos (gaugeEnvelope_pos hν he (stepSize_pos j') hj)
    (gaugeEnvelope_pos hν hr (stepSize_pos i) hi)

theorem scaleLaw_comp (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (he : η ≤ 1/3)
    (hi : stepSize i ≤ 1) (hj : stepSize j' ≤ 1) :
    stretchLaw (scaleLaw ν ρ i) (stepRatio_pos i j')
      (√((stepRatio i j' : ℝ)*gaugeChange ν ρ η i j')) (gaugeChange ν ρ η i j') =
      scaleLaw ν η j' := by
  have ht := stepSize_pos i
  have hs := stepSize_pos j'
  have hg := gaugeEnvelope_pos hν hr ht hi
  have hf := gaugeEnvelope_pos hν he hs hj
  have hd : (i.val.2-i.val.1)*stepRatio i j' = j'.val.2-j'.val.1 :=
    mul_div_cancel₀ _ (sub_pos.mpr i.property).ne'
  rw [scaleLaw,stretchLaw_comp _ _ (sub_pos.mpr j'.property) hd,
    ← Real.sqrt_mul (by positivity),stepRatio_real,gaugeChange,scaleLaw]
  have hw : stepSize i * gaugeEnvelope ν ρ (stepSize i) *
      (stepSize j' / stepSize i *
       (gaugeEnvelope ν η (stepSize j') / gaugeEnvelope ν ρ (stepSize i))) =
      stepSize j' * gaugeEnvelope ν η (stepSize j') := by field_simp
  rw [hw,mul_div_cancel₀ _ hg.ne']

end FPP3
