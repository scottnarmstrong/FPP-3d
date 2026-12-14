module

public import FPP3.Prism.GaussianArcJensen
public import FPP3.Prism.VelocityMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian Poincaré and concentration inequalities

The quarter circle comparison gives dimension-free bounds with
factor (π/2)². The variance inequality also applies to locally
Lipschitz functions with integrable gradient energy.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

variable {F : (ι → ℝ) → ℝ} {L : ℝ}

theorem normalVector_integrable_squares (ι : Type*) [Fintype ι] :
    Integrable (fun x : ι → ℝ => ∑ i, x i ^ 2) (normalVector ι) := by
  apply integrable_finsetSum
  intro i _
  exact integrable_comp_eval (X := fun _ => ℝ) (μ := fun _ => gaussianReal 0 1) (i := i)
    (f := fun z : ℝ => z^2) (memLp_id_gaussianReal' 2 (by simp)).integrable_sq

theorem euclideanLipSq_memLp (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    MemLp F 2 (normalVector ι) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hh : Integrable (fun x : ι → ℝ => 2 * L * (∑ i, x i ^ 2) + 2 * (F 0)^2) (normalVector ι) :=
    ((normalVector_integrable_squares ι).const_mul (2*L)).add (integrable_const (2*(F 0)^2))
  apply (memLp_two_iff_integrable_sq hm.aestronglyMeasurable).mpr
  refine hh.mono' (hm.pow_const _).aestronglyMeasurable (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
  have he := hf x 0
  simp only [Pi.zero_apply,sub_zero] at he
  linarith only [he,sq_nonneg (F x - 2*F 0)]

theorem normalVector_poincare (hf : LocallyLipschitz F)
    (hd : ∀ᵐ x ∂normalVector ι, DifferentiableAt ℝ F x)
    (hF : Integrable F (normalVector ι))
    (hi : Integrable (gradientEnergy F) (normalVector ι)) :
    variance F (normalVector ι) ≤ (π/2)^2 * ∫ x, gradientEnergy F x ∂normalVector ι := by
  obtain ⟨hj,he⟩ := gaussianVelocity_square hi
  have hk : Integrable (fun z => (1 * gaussianVelocity F z)^2) (normalPairLaw ι) := by
    simpa only [one_mul] using hj
  have hh := (gaussian_comparison hf hd hF (Even.convexOn_pow (𝕜 := ℝ) even_two)
    (by fun_prop) sq_nonneg 1 hk).2
  rw [variance_eq_integral hF.aemeasurable,← he]
  simpa only [one_mul] using hh

theorem normalVector_variance (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    variance F (normalVector ι) ≤ (π/2)^2 * L := by
  have hl := euclideanLipSq_lipschitz hL hf
  have hi := integrable_gradientEnergy hL hf
  have hh := normalVector_poincare hl.locallyLipschitz (normalVector_ae_differentiableAt hl)
    ((euclideanLipSq_memLp hL hf).integrable (by norm_num)) hi
  refine hh.trans (mul_le_mul_of_nonneg_left ?_ (sq_nonneg _))
  have he := integral_mono hi (integrable_const L) fun x => euclideanLipSq_gradient hL hf x
  simpa only [integral_const,probReal_univ,one_smul] using he

theorem normalVector_concentration (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (t : ℝ) :
    let G := fun x => exp (t * (F x - ∫ y, F y ∂normalVector ι))
    Integrable G (normalVector ι) ∧ (∫ x, G x ∂normalVector ι) ≤ exp ((t*(π/2))^2 * L / 2) := by
  have hl := euclideanLipSq_lipschitz hL hf
  obtain ⟨hj,he⟩ := gaussianVelocity_exponential hL hf t
  obtain ⟨hi,hh⟩ := gaussian_comparison hl.locallyLipschitz (normalVector_ae_differentiableAt hl)
    ((euclideanLipSq_memLp hL hf).integrable (by norm_num)) convexOn_exp
    continuous_exp (fun _ => (exp_pos _).le) t hj
  exact ⟨hi,hh.trans he⟩

end FPP3
