module

public import FPP3.Prism.BoundedGibbs
public import FPP3.Prism.NormalGibbs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Initial and terminal steps of a projection argument
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

theorem weighted_integral_sq {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {q F : Ω → ℝ} (hq : UnitLikelihood q) (hf : Measurable F)
    (hi : Integrable (fun x => F x^2) P) :
    (∫ x, q x * F x ∂P)^2 ≤ (∫ x, q x ∂P) * ∫ x, F x^2 ∂P := by
  have hh := weightedMean_mul P hq F
  have hj := likelihood_mul_integrable hq hi
  have hx := weighted_square_le hq hf hj hh.symm
  have he := integral_mono hj hi fun x => mul_le_of_le_one_left (sq_nonneg _) (hq.2 x).2
  rw [← hh,mul_pow,pow_two, mul_assoc]
  exact mul_le_mul_of_nonneg_left (hx.trans he) (likelihood_integral_bounds hq).1

theorem normalDiscrepancy_tail (h : ∀ i, a i^2 + b i^2 = 1)
    (hq : UnitLikelihood q) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    (likelihoodGap (normalVector ι) q F - normalDiscrepancy a b q F)^2 ≤
      (∫ x, q x ∂normalVector ι) * normalVariation a b F := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi := (euclideanLipSq_memLp hL hf).integrable (by norm_num)
  have he : UnitLikelihood (fun z : (ι → ℝ) × (ι → ℝ) => q (normalMix a b z.1 z.2)) :=
    likelihood_preserving (measurable_normalMix a b) hq
  have hh := normalMix_right_lip hL hf a
    (show ∀ i, b i^2 ≤ 1 from fun i => by linarith only [h i,sq_nonneg (a i)])
  have hk := slice_square_integrable (P := normalVector ι) (by positivity)
    (measurable_normalResidual a b hm) (normalResidual_lip a b hh)
    (fun x => normalResidual_centered _ _ _ x (normalMix_right_integrable h hL hf x))
  rw [← normalResidual_integral h hq hm hi,← normalMix_integral h hq.1]
  exact weighted_integral_sq he (measurable_normalResidual a b hm) hk

theorem normalDiscrepancy_start (h : ∀ i, a i^2 + b i^2 = 1)
    (hq : UnitLikelihood q) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) {M t : ℝ} (hb : ∀ x, |F x| ≤ M) (hs : |t| * M ≤ 1) :
    t * |normalDiscrepancy a b q F| ≤
      atomInformation (normalVector ι) (normalAverage a b q) +
      t^2*(∫ x, F x^2 ∂normalVector ι)*(∫ x, q x ∂normalVector ι) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hh := bounded_gibbs_abs (P := normalVector ι) (normalAverage_unit a b hq)
    (measurable_normalAverage a b hm) (normalAverage_abs_le a b hm hb) hs
  rw [normalAverage_integral h hq.1 (likelihood_integrable hq)] at hh
  have hv := normalVariation_nonneg a b F
  rw [normalVariation_eq h hL hf] at hv
  exact hh.trans (add_le_add_right
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (sub_nonneg.mp hv) (sq_nonneg _))
      (likelihood_integral_bounds hq).1) _)

end FPP3
