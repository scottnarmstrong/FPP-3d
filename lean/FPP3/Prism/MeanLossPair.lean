module

public import FPP3.Prism.NormalCosineTaylor
public import FPP3.Prism.MeanLinearTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The averaged first-order term of the corrected cosine expansion
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H Y : Ω → (ι → ℝ) → ℝ} {V : Ω → ι → ℝ}


noncomputable def meanLossPair (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ) (V : Ω → ι → ℝ)
    (τ : ℝ) : ℝ :=
  ∫ w, normalLossPair τ (V w) (H w) ∂P

theorem measurable_normalLossPair (hm : Measurable (Function.uncurry H)) (hv : Measurable V) (τ : ℝ) :
    Measurable (fun w => normalLossPair τ (V w) (H w)) := by
  have hh : Measurable (fun z : Ω × (ι → ℝ) => normalLinear (V z.1) z.2) :=
    Finset.measurable_sum _ fun i _ =>
      ((measurable_pi_apply i |>.comp measurable_snd).mul
        ((measurable_pi_apply i |>.comp hv).comp measurable_fst))
  have hc : Continuous (cosineLossSlope τ) := by unfold cosineLossSlope; fun_prop
  exact ((hc.measurable.comp hh).mul hm).stronglyMeasurable.integral_prod_right'.measurable

theorem normalLossPair_bound (hτ : 0 < τ) (hf : MemLp F 2 (normalVector ι)) (v : ι → ℝ) :
    |normalLossPair τ v F| ≤ 2*((∑ i, v i^2) + (∫ x, F x^2 ∂normalVector ι)) := by
  have hv : MemLp (normalLinear v) 2 (normalVector ι) := normal_projection_memLp v
  have hi := integrable_cosineLossSlope_mul hτ hv hf
  have hh : Integrable (fun x => normalLinear v x^2 + F x^2) (normalVector ι) :=
    hv.integrable_sq.add hf.integrable_sq
  rw [← normalLinear_square,← integral_add hv.integrable_sq hf.integrable_sq,← integral_const_mul]
  refine abs_integral_le_integral_abs.trans (integral_mono hi.abs (hh.const_mul _) fun x => ?_)
  rw [abs_mul]
  refine (mul_le_mul_of_nonneg_right (cosineLossSlope_bound hτ _) (abs_nonneg _)).trans ?_
  nlinarith only [sq_nonneg (|normalLinear v x| - |F x|),sq_abs (normalLinear v x),sq_abs (F x)]

theorem integrable_normalLossPair [IsProbabilityMeasure P] (hτ : 0 < τ)
    (hm : Measurable (Function.uncurry H)) (hv : Measurable V)
    (hk : ∀ w, (∑ i, V w i^2) ≤ K) (hL : 0 ≤ L) (hl : ∀ w, EuclideanLipSq L (H w))
    (hb : ∀ w, (∫ x, H w x ∂normalVector ι)^2 ≤ M) :
    Integrable (fun w => normalLossPair τ (V w) (H w)) P := by
  refine Integrable.of_bound (measurable_normalLossPair hm hv τ).aestronglyMeasurable
    (2*(K+((π/2)^2*L+M))) (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs]
  exact (normalLossPair_bound hτ (euclideanLipSq_memLp hL (hl w)) _).trans
    (mul_le_mul_of_nonneg_left (add_le_add (hk w) (normalVector_second hL (hl w) (hb w)))
      (by norm_num))

end FPP3
