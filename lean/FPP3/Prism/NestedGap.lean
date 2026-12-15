module

public import FPP3.Prism.NestedTelescope
public import FPP3.Prism.HeatMeasurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cost of a test under nested observations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι}


noncomputable def testEnergy (J : ℕ → Set ι) (F : (ι → ℝ) → ℝ) : ℝ :=
  weightedExposure (testProfile J F)

theorem nested_gap (hJ : ∀ l, J l ⊆ J (l+1)) (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hf : NestedLip L J F)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*L)) ≤ 1 / 12) :
    |likelihoodGap (normalVector ι) q F| ≤
      weightedExposure (projectedEntropy J (remainingSchedule 0) q) / θ +
      2*θ*testEnergy J F*(∫ x, q x ∂normalVector ι) := by
  have hh := nested_telescope hJ hq hL hf hθ hs
  have hs' : (π/2)^2 * (θ^2 * L) ≤ 1 / 12 := by
    refine le_trans ?_ hs
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (by linarith only [hL])
      (sq_nonneg _)) (sq_nonneg _)
  have hi := normalDiscrepancy_bernstein (projection_unit (J 0) (remainingSchedule_bounds 0 0).1.le
    (remainingSchedule_bounds 0 0).2.le) hq hL hf.1 hs'
  have he : |projectedGap J (remainingSchedule 0) q F 0| ≤ projectedEntropy J (remainingSchedule 0) q 0 / θ +
      2*θ*(∫ x, F x^2 ∂normalVector ι)*(∫ x, q x ∂normalVector ι) := by
    apply (mul_le_mul_iff_right₀ hθ).mp
    rw [mul_add,mul_div_cancel₀ _ hθ.ne',projectedGap,projectedEntropy]
    linarith only [hi]
  have hu := abs_sub_le (likelihoodGap (normalVector ι) q F)
    (projectedGap J (remainingSchedule 0) q F 0) 0
  rw [sub_zero,sub_zero] at hu
  unfold testEnergy weightedExposure
  rw [add_div,testProfile]
  linarith only [hh,he,hu]

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {H : Ω → (ι → ℝ) → ℝ}

theorem measurable_testProfile (hm : Measurable (Function.uncurry H)) (J : ℕ → Set ι) :
    ∀ l, Measurable (fun x => testProfile J (H x) l)
  | 0 => (hm.pow_const 2).stronglyMeasurable.integral_prod_right'.measurable
  | _+1 => (measurable_normalVariation hm _ _).div_const _

theorem measurable_testEnergy (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, NestedLip L J (H w)) (hb : ∀ w x, |H w x| ≤ M) :
    Measurable (fun w => testEnergy J (H w)) :=
  measurable_weightedExposure (measurable_testProfile hm J)
    (fun w => testProfile_bounded hL (hf w) (hb w))

theorem integrable_testEnergy (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, NestedLip L J (H w)) (hb : ∀ w x, |H w x| ≤ M) :
    Integrable (fun w => testEnergy J (H w)) P :=
  integrable_weightedExposure (measurable_testProfile hm J)
    (fun w => testProfile_bounded hL (hf w) (hb w))

theorem integral_testEnergy (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, NestedLip L J (H w)) (hb : ∀ w x, |H w x| ≤ M) :
    (∫ w, testEnergy J (H w) ∂P) =
      weightedExposure (fun l => ∫ w, testProfile J (H w) l ∂P) :=
  weightedExposure_integral (measurable_testProfile hm J)
    (fun w => testProfile_bounded hL (hf w) (hb w))

end FPP3
