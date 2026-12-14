module

public import FPP3.Prism.GaussianArcAverage
public import FPP3.Prism.ProjectionMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian moments of the rotation velocity

The independent velocity vector has a Gaussian projection onto the
gradient. The square identity retains the full mean gradient energy.
The exponential bound uses its uniform bound.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

noncomputable def gradientEnergy (F : (ι → ℝ) → ℝ) (x : ι → ℝ) : ℝ :=
  ∑ i, coordinateGradient F x i ^ 2

theorem measurable_gradientEnergy (F : (ι → ℝ) → ℝ) : Measurable (gradientEnergy F) := by
  have hh := measurable_coordinateGradient F
  unfold gradientEnergy
  fun_prop

theorem gradientEnergy_nonneg (F : (ι → ℝ) → ℝ) (x : ι → ℝ) : 0 ≤ gradientEnergy F x :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

variable {F : (ι → ℝ) → ℝ} {L : ℝ}

theorem integrable_gradientEnergy (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    Integrable (gradientEnergy F) (normalVector ι) := by
  refine (integrable_const L).mono' (measurable_gradientEnergy F).aestronglyMeasurable
    (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (gradientEnergy_nonneg F x)]
  exact euclideanLipSq_gradient hL hf x

theorem gaussianVelocity_square (hi : Integrable (gradientEnergy F) (normalVector ι)) :
    Integrable (fun z => gaussianVelocity F z ^ 2) (normalPairLaw ι) ∧
      (∫ z, gaussianVelocity F z ^ 2 ∂normalPairLaw ι) =
        (π/2)^2 * ∫ x, gradientEnergy F x ∂normalVector ι := by
  have hh (x : ι → ℝ) : (∫ y, gaussianVelocity F (x,y) ^ 2 ∂normalVector ι) =
      (π/2)^2 * gradientEnergy F x :=
    (projection_square (coordinateGradient F x) (π/2)).2
  have he : Integrable (fun z => gaussianVelocity F z ^ 2) (normalPairLaw ι) := by
    refine integrable_nonnegative_prod ((measurable_gaussianVelocity F).pow_const _)
      (fun _ => sq_nonneg _) (fun x => (projection_square (coordinateGradient F x) (π/2)).1) ?_
    simp_rw [hh]
    exact hi.const_mul _
  refine ⟨he,?_⟩
  rw [normalPairLaw,integral_prod _ he]
  simp_rw [hh]
  rw [integral_const_mul]

theorem gaussianVelocity_exponential (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (t : ℝ) :
    Integrable (fun z => exp (t * gaussianVelocity F z)) (normalPairLaw ι) ∧
      (∫ z, exp (t * gaussianVelocity F z) ∂normalPairLaw ι) ≤ exp ((t*(π/2))^2 * L / 2) := by
  let V := fun z => exp (t * gaussianVelocity F z)
  let C := exp ((t*(π/2))^2 * L / 2)
  have he (x : ι → ℝ) :
      Integrable (fun y => V (x,y)) (normalVector ι) ∧ (∫ y, V (x,y) ∂normalVector ι) ≤ C := by
    unfold V gaussianVelocity
    simp only [← mul_assoc t (π/2)]
    obtain ⟨hi,hh⟩ := projection_exponential (coordinateGradient F x) (t*(π/2))
    refine ⟨hi,hh.trans_le (exp_le_exp.mpr ?_)⟩
    exact div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_left (euclideanLipSq_gradient hL hf x) (sq_nonneg _)) (by norm_num)
  have hm : Measurable V := (measurable_const.mul (measurable_gaussianVelocity F)).exp
  have hi : Integrable V (normalPairLaw ι) := by
    refine integrable_nonnegative_prod hm (fun _ => (exp_pos _).le) (fun x => (he x).1) ?_
    refine (integrable_const C).mono' hm.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable ?_
    refine ae_of_all _ fun x => ?_
    rw [Real.norm_eq_abs,abs_of_nonneg (integral_nonneg (fun _ => (exp_pos _).le))]
    exact (he x).2
  refine ⟨hi,?_⟩
  change (∫ z, V z ∂(normalVector ι).prod (normalVector ι)) ≤ C
  rw [integral_prod V hi]
  have hu := integral_mono hi.integral_prod_left (integrable_const C) fun x => (he x).2
  simpa only [integral_const,probReal_univ,one_smul] using hu

end FPP3
