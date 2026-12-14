module

public import FPP3.Prism.GaussianProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two exact test integrals of a projection

The one-dimensional variance and moment-generating function include
the degenerate case when all projection coefficients vanish.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

theorem projection_transfer (g : ι → ℝ) {φ : ℝ → ℝ} (hm : Measurable φ)
    (hi : Integrable (fun z => φ (√(∑ i, g i ^ 2) * z)) (gaussianReal 0 1)) :
    Integrable (fun x => φ (∑ i, x i * g i)) (normalVector ι) ∧
    (∫ x, φ (∑ i, x i * g i) ∂normalVector ι) =
      ∫ z, φ (√(∑ i, g i ^ 2) * z) ∂gaussianReal 0 1 := by
  have hf : Measurable (fun x : ι → ℝ => ∑ i, x i * g i) := by fun_prop
  have hg : Measurable (fun z : ℝ => √(∑ i, g i ^ 2) * z) := by fun_prop
  constructor
  · refine (integrable_map_measure hm.aestronglyMeasurable hf.aemeasurable).mp ?_
    rw [normal_projection]
    exact (integrable_map_measure hm.aestronglyMeasurable hg.aemeasurable).mpr hi
  rw [← integral_map hf.aemeasurable hm.aestronglyMeasurable,normal_projection,
    integral_map hg.aemeasurable hm.aestronglyMeasurable]

theorem standard_gaussian_square :
    (∫ x, x^2 ∂gaussianReal 0 1) = 1 := by
  have he := variance_id_gaussianReal (μ := 0) (v := 1)
  rw [variance_eq_sub (memLp_id_gaussianReal' 2 (by simp))] at he
  simpa only [Pi.pow_apply,id_eq,integral_id_gaussianReal,NNReal.coe_one,zero_pow,
    ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,sub_zero] using he

theorem projection_square (g : ι → ℝ) (t : ℝ) :
    Integrable (fun x => (t * ∑ i, x i * g i)^2) (normalVector ι) ∧
    (∫ x, (t * ∑ i, x i * g i)^2 ∂normalVector ι) = t^2 * ∑ i, g i^2 := by
  let s := √(∑ i, g i ^ 2)
  have he (z : ℝ) : (t * (s*z))^2 = (t^2*s^2) * z^2 := by ring
  have hi : Integrable (fun z => (t * (s*z))^2) (gaussianReal 0 1) := by
    simp_rw [he]
    exact (memLp_id_gaussianReal' 2 (by simp)).integrable_sq.const_mul _
  obtain ⟨hl,hu⟩ := projection_transfer g (φ := fun z => (t*z)^2) (by fun_prop) hi
  refine ⟨hl,hu.trans ?_⟩
  change (∫ z, (t * (s*z))^2 ∂gaussianReal 0 1) = _
  simp_rw [he]
  rw [integral_const_mul,standard_gaussian_square,mul_one]
  unfold s
  rw [sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)]

theorem projection_exponential (g : ι → ℝ) (t : ℝ) :
    Integrable (fun x => exp (t * ∑ i, x i * g i)) (normalVector ι) ∧
    (∫ x, exp (t * ∑ i, x i * g i) ∂normalVector ι) = exp (t^2 * (∑ i, g i^2) / 2) := by
  let s := √(∑ i, g i ^ 2)
  have hi : Integrable (fun z => exp (t * (s*z))) (gaussianReal 0 1) := by
    simp_rw [← mul_assoc t s]
    exact integrable_exp_mul_gaussianReal _
  obtain ⟨hl,hu⟩ := projection_transfer g (φ := fun z => exp (t*z)) (by fun_prop) hi
  refine ⟨hl,hu.trans ?_⟩
  change (∫ z, exp (t * (s*z)) ∂gaussianReal 0 1) = _
  simp_rw [← mul_assoc t s]
  change mgf id (gaussianReal 0 1) (t*s) = _
  unfold s
  simp only [mgf_id_gaussianReal,mul_pow,sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)]
  simp

end FPP3
