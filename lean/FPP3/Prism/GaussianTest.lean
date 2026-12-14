module

public import FPP3.Prism.Cosine
public import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Tactic.FieldSimp

/-!
# Exact Gaussian expectation of the discarded part of the test

The identity also covers the degenerate Gaussian. No uniform positive lower
bound on the variance of a linear projection is required.
-/

public section

open MeasureTheory ProbabilityTheory Filter Real
open scoped NNReal

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {X : Ω → ℝ} {v : ℝ≥0}

theorem integrable_cos_comp [IsFiniteMeasure P] (hX : AEMeasurable X P) :
    Integrable (fun ω => cos (X ω)) P :=
  Integrable.of_bound (continuous_cos.measurable.comp_aemeasurable hX).aestronglyMeasurable 1
    (Eventually.of_forall fun _ => by rw [Real.norm_eq_abs]; exact abs_cos_le_one _)

theorem integrable_sin_comp [IsFiniteMeasure P] (hX : AEMeasurable X P) :
    Integrable (fun ω => sin (X ω)) P :=
  Integrable.of_bound (continuous_sin.measurable.comp_aemeasurable hX).aestronglyMeasurable 1
    (Eventually.of_forall fun _ => by rw [Real.norm_eq_abs]; exact abs_sin_le_one _)

theorem integrable_cosineTest [IsFiniteMeasure P] (hX : AEMeasurable X P) (T : ℝ) :
    Integrable (fun ω => cosineTest T (X ω)) P :=
  ((integrable_const (1 : ℝ)).sub (integrable_cos_comp (hX.div_const T))).const_mul _

private theorem centered_gaussian_exp (v : ℝ≥0) (t : ℝ) :
    Integrable (fun x : ℝ => Complex.exp (↑(t * x) * Complex.I)) (gaussianReal 0 v) ∧
    (∫ x : ℝ, Complex.exp (↑(t * x) * Complex.I) ∂gaussianReal 0 v) =
      ↑(exp (-(v : ℝ) * t ^ 2 / 2)) := by
  constructor
  · exact Integrable.of_bound (by fun_prop) 1
      (Eventually.of_forall fun x => (Complex.norm_exp_ofReal_mul_I _).le)
  · simp_rw [Complex.ofReal_mul]
    rw [← charFun_apply_real, charFun_gaussianReal, Complex.ofReal_exp]
    congr 1
    push_cast
    ring

theorem integral_cos_centered_gaussian (v : ℝ≥0) (t : ℝ) :
    (∫ x : ℝ, cos (t * x) ∂gaussianReal 0 v) = exp (-(v : ℝ) * t ^ 2 / 2) := by
  obtain ⟨hi, h⟩ := centered_gaussian_exp v t
  have he := integral_re hi
  rw [h] at he
  simpa only [RCLike.re_to_complex, Complex.exp_ofReal_mul_I_re,
    Complex.ofReal_re] using he

theorem integral_sin_centered_gaussian (v : ℝ≥0) (t : ℝ) :
    (∫ x : ℝ, sin (t * x) ∂gaussianReal 0 v) = 0 := by
  obtain ⟨hi, h⟩ := centered_gaussian_exp v t
  have he := integral_im hi
  rw [h] at he
  simpa only [RCLike.im_to_complex, Complex.exp_ofReal_mul_I_im,
    Complex.ofReal_im] using he

theorem integral_sq_centered_gaussian (hX : HasLaw X (gaussianReal 0 v) P) :
    (∫ ω, X ω ^ 2 ∂P) = v := by
  have h := variance_fun_id_gaussianReal (μ := 0) (v := v)
  rw [variance_eq_integral measurable_id'.aemeasurable] at h
  simp only [integral_id_gaussianReal, sub_zero] at h
  exact (hX.integral_comp (f := fun x => x ^ 2) (by fun_prop)).trans h

theorem integral_cosineTest_gaussian (hX : HasLaw X (gaussianReal 0 v) P) (T : ℝ) :
    (∫ ω, cosineTest T (X ω) ∂P) =
      2 * T ^ 2 * (1 - exp (-(v : ℝ) / (2 * T ^ 2))) := by
  have hm : Continuous (cosineTest T) := by unfold cosineTest; fun_prop
  refine (hX.integral_comp hm.aestronglyMeasurable).trans ?_
  have hi : Integrable (fun x : ℝ => cos (x / T)) (gaussianReal 0 v) :=
    integrable_cos_comp (by fun_prop)
  have he : (∫ x : ℝ, cos (x / T) ∂gaussianReal 0 v) =
      exp (-(v : ℝ) / (2 * T ^ 2)) := by
    have h := integral_cos_centered_gaussian v T⁻¹
    simp_rw [inv_mul_eq_div] at h
    rw [h]
    congr 1
    rw [inv_pow, div_mul_eq_div_div_swap, ← div_eq_mul_inv]
  unfold cosineTest
  rw [integral_const_mul, integral_sub (integrable_const _) hi, he]
  simp

/-- The expected gap between the square and the bounded test at a Gaussian. -/
theorem integral_gaussian_gap (hX : HasLaw X (gaussianReal 0 v) P) (T : ℝ) :
    (∫ ω, X ω ^ 2 - cosineTest T (X ω) ∂P) = gaussianCorrection T v := by
  have : IsProbabilityMeasure P := hX.isProbabilityMeasure
  have h₂ : MemLp X 2 P := hX.memLp (memLp_id_gaussianReal' _ (by norm_num))
  rw [integral_sub h₂.integrable_sq (integrable_cosineTest hX.aemeasurable T),
    integral_sq_centered_gaussian hX, integral_cosineTest_gaussian hX]
  rfl

end FPP3
