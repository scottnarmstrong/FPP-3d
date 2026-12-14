module

public import FPP3.Prism.SlopeMeasurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrability of the conditional slope tests
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]
    {F : Ω → (ι → ℝ) → ℝ} {W v : Ω → ι → ℝ}
variable {B : Finset ι} {J : ℕ → Set ι} {m : ℕ} {S : Set ι}
    {E K θ ε : ℝ} {P : Measure Ω} [IsProbabilityMeasure P]

theorem integrable_slopeError {q : Ω → ℝ} (hq : UnitLikelihood q) (hf : Measurable (Function.uncurry F)) (hw : Measurable W)
    (hF : ∀ z, DisplacementProfile E K m S J (F z))
    (hB : ∀ i ∈ B, i ∉ S) (hW : ∀ z, (∑ i ∈ B, W z i^2) ≤ 4*E) :
    Integrable (fun z => q z * slopeError B (F z) (W z)) P := by
  refine likelihood_mul_integrable hq
    (Integrable.of_bound (measurable_slopeError hf hw B).aestronglyMeasurable
      (slopeMaximum E) (ae_of_all _ fun z => ?_))
  rw [Real.norm_eq_abs,abs_of_nonneg (slopeError_nonneg _ _ _)]
  exact slopeError_le (hF z) hB (hW z)

omit [MeasurableSpace Ω] in
theorem slopeProbe_component (hF : ∀ z, DisplacementProfile E K m S J (F z))
    (hB : ∀ i ∈ B, i ∉ S) (hW : ∀ z, (∑ i ∈ B, W z i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε) (z : Ω) (i : ι) :
    |slopeProbe B (F z) (W z) ε i| ≤ 1 := by
  have hh := coordinate_le_sqrt (slopeProbe_unit (hF z) hB (hW z) hc.2.2.2.2.1) i
  rwa [sqrt_one] at hh

theorem integrable_slopeProduct {q : Ω → ℝ} (hq : UnitLikelihood q) (hf : Measurable (Function.uncurry F)) (hw : Measurable W)
    (hF : ∀ z, DisplacementProfile E K m S J (F z))
    (hB : ∀ i ∈ B, i ∉ S) (hW : ∀ z, (∑ i ∈ B, W z i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε) (i : ι) :
    Integrable (fun z => q z * W z i * slopeProbe B (F z) (W z) ε i) P := by
  have hm := ((hq.1.mul ((measurable_pi_apply i).comp hw)).mul
    ((measurable_pi_apply i).comp (measurable_slopeProbe hf hw B ε)))
  refine Integrable.of_bound hm.aestronglyMeasurable (√(4*E)) (ae_of_all _ fun z => ?_)
  rw [Real.norm_eq_abs,abs_mul,abs_mul,abs_of_nonneg (hq.2 z).1]
  by_cases h : i ∈ B
  · have hh : |W z i| ≤ √(4*E) := by
      rw [← sqrt_sq_eq_abs]
      exact sqrt_le_sqrt ((Finset.single_le_sum (f := fun i => W z i^2)
        (fun _ _ => sq_nonneg _) h).trans (hW z))
    exact (mul_le_of_le_one_right (mul_nonneg (hq.2 z).1 (abs_nonneg _))
      (slopeProbe_component hF hB hW hc z i)).trans
        ((mul_le_of_le_one_left (abs_nonneg _) (hq.2 z).2).trans hh)
  rw [slopeProbe_zero h,abs_zero,mul_zero]
  exact sqrt_nonneg _

theorem integrable_slopeDisplacement {q : Ω × (ι → ℝ) → ℝ} (hq : UnitLikelihood q) (hf : Measurable (Function.uncurry F)) (hw : Measurable W)
    (hF : ∀ z, DisplacementProfile E K m S J (F z))
    (hB : ∀ i ∈ B, i ∉ S) (hW : ∀ z, (∑ i ∈ B, W z i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε) :
    Integrable (fun z => q z * penalizedDisplacement K (F z.1) (slopeProbe B (F z.1) (W z.1) ε) z.2) (P.prod (normalVector ι)) := by
  have hm := measurable_penalizedDisplacement hf (measurable_slopeProbe hf hw B ε) K
  refine likelihood_mul_integrable hq (Integrable.of_bound hm.aestronglyMeasurable
    (√(4*E)+K) (ae_of_all _ fun z => ?_))
  rw [Real.norm_eq_abs]
  exact penalizedDisplacement_bound (hF z.1) hB (hW z.1) hc z.2

end FPP3
