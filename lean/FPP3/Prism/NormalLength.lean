module

public import FPP3.Prism.GlobalSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dependence of a smoothed value on the Gaussian scale
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

noncomputable def normalLength (ι : Type*) [Fintype ι] : ℝ :=
  ∫ x, √(∑ i, x i^2) ∂normalVector ι

noncomputable def normalLengthSq (ι : Type*) [Fintype ι] : ℝ :=
  ∫ x, (∑ i, x i^2) ∂normalVector ι

theorem normalLength_integrable (ι : Type*) [Fintype ι] :
    Integrable (fun x => √(∑ i, x i^2)) (normalVector ι) := by
  refine ((integrable_const 1).add (normalVector_integrable_squares ι)).mono'
    (show Measurable (fun x : ι → ℝ => √(∑ i, x i^2)) from
      (Finset.measurable_sum _ fun i _ => (measurable_pi_apply i).pow_const _).sqrt).aestronglyMeasurable
    (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (sqrt_nonneg _),Pi.add_apply]
  have hn : 0 ≤ (∑ i, x i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  exact sqrt_le_iff.mpr ⟨by positivity,by linarith only [hn,sq_nonneg (∑ i, x i^2)]⟩

theorem normalLength_nonneg (ι : Type*) [Fintype ι] :
    0 ≤ normalLength ι := integral_nonneg fun _ => sqrt_nonneg _

theorem normalLengthSq_nonneg (ι : Type*) [Fintype ι] :
    0 ≤ normalLengthSq ι := integral_nonneg fun _ => Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem euclideanLipSq_affine (hf : EuclideanLipSq L F) (z : ι → ℝ) (a : ℝ) :
    EuclideanLipSq (L*a^2) (fun x => F (z+a • x)) := by
  intro x y
  refine (hf _ _).trans_eq ?_
  rw [mul_assoc,Finset.mul_sum _ _ (a^2)]
  exact congrArg (fun r => L*r) (Finset.sum_congr rfl fun i _ => by
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring)

theorem euclideanLipSq_scale_difference (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (z x : ι → ℝ) (a b : ℝ) :
    |F (z+a • x)-F (z+b • x)| ≤ √L * |a-b| * √(∑ i, x i^2) := by
  rw [← sqrt_sq_eq_abs,← sqrt_sq_eq_abs (a-b),← sqrt_mul hL,
    ← sqrt_mul (mul_nonneg hL (sq_nonneg _))]
  refine sqrt_le_sqrt ((hf _ _).trans_eq ?_)
  rw [mul_assoc L,Finset.mul_sum _ _ ((a-b)^2)]
  exact congrArg (fun r => L*r) (Finset.sum_congr rfl fun i _ => by
    simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul]
    ring)

theorem normal_scale_difference (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hr : ∀ x, |F x| ≤ R) (z : ι → ℝ) (a b : ℝ) :
    |(∫ x, F (z+a • x) ∂normalVector ι) - (∫ x, F (z+b • x) ∂normalVector ι)| ≤
      √L * |a-b| * normalLength ι := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi (a : ℝ) : Integrable (fun x => F (z+a • x)) (normalVector ι) :=
    bounded_integrable_real (hm.comp (by fun_prop)) (fun _ => hr _)
  rw [← integral_sub (hi a) (hi b),normalLength,← integral_const_mul]
  exact abs_integral_le_integral_abs.trans (integral_mono ((hi a).sub (hi b)).abs
    ((normalLength_integrable ι).const_mul _) (fun x => euclideanLipSq_scale_difference hL hf z x a b))

end FPP3
