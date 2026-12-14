module

public import FPP3.Prism.NormalResidual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variance accounting along nested Gaussian observations
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

theorem normalVariation_fiber (hR : 0 ≤ R) (hm : Measurable F)
    (hf : ∀ x, EuclideanLipSq R (fun y => F (normalMix a b x y))) :
    normalVariation a b F =
      ∫ x, variance (fun y => F (normalMix a b x y)) (normalVector ι) ∂normalVector ι := by
  have hc := normalResidual_centered a b F
  have hi := slice_square_integrable (P := normalVector ι) hR (measurable_normalResidual a b hm)
    (normalResidual_lip a b hf)
    (fun x => hc x ((euclideanLipSq_memLp hR (hf x)).integrable (by norm_num)))
  rw [normalVariation,normalPairLaw,integral_prod _ hi]
  refine integral_congr_ae (ae_of_all _ fun x => ?_)
  exact (variance_eq_integral (euclideanLipSq_memLp hR (hf x)).aemeasurable).symm

theorem normalVariation_le (hR : 0 ≤ R) (hm : Measurable F)
    (hf : ∀ x, EuclideanLipSq R (fun y => F (normalMix a b x y))) :
    normalVariation a b F ≤ (π/2)^2 * R := by
  rw [normalVariation_fiber hR hm hf]
  have hi : Integrable (fun x => variance (fun y => F (normalMix a b x y)) (normalVector ι)) (normalVector ι) := by
    have hc := normalResidual_centered a b F
    have hh := slice_square_integrable (P := normalVector ι) hR (measurable_normalResidual a b hm)
      (normalResidual_lip a b hf)
      (fun x => hc x ((euclideanLipSq_memLp hR (hf x)).integrable (by norm_num)))
    refine hh.integral_prod_left.congr (ae_of_all _ fun x => ?_)
    exact (variance_eq_integral (euclideanLipSq_memLp hR (hf x)).aemeasurable).symm
  have hh := integral_mono hi (integrable_const _) (fun x => normalVector_variance hR (hf x))
  simpa only [integral_const,probReal_univ,one_smul] using hh

theorem normalVariation_eq (h : ∀ i, a i^2 + b i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    normalVariation a b F = (∫ x, F x^2 ∂normalVector ι) -
      (∫ x, normalAverage a b F x ^2 ∂normalVector ι) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hh := normalMix_right_lip hL hf a
    (show ∀ i, b i^2 ≤ 1 from fun i => by linarith only [h i,sq_nonneg (a i)])
  have he (x) : variance (fun y => F (normalMix a b x y)) (normalVector ι) =
      normalAverage a b (fun x => F x^2) x - (normalAverage a b F x)^2 :=
    variance_eq_sub (euclideanLipSq_memLp (by positivity) (hh x))
  have hi := (euclideanLipSq_memLp hL hf).integrable_sq
  have hj := (euclideanLipSq_memLp hL (normalAverage_lip_le h hL hf)).integrable_sq
  rw [normalVariation_fiber (by positivity) hm hh]
  simp_rw [he]
  rw [integral_sub (normalAverage_integrable h hi) hj,normalAverage_integral h (hm.pow_const _) hi]

theorem normalVariation_step (h : ∀ i, a i^2 + b i^2 = 1)
    (h' : ∀ i, c i^2 + d i^2 = 1) (hu : ∀ i, u i^2 + v i^2 = 1) (he : ∀ i, a i * c i = u i)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    normalVariation c d (normalAverage a b F) =
      normalVariation u v F - normalVariation a b F := by
  rw [normalVariation_eq h' hL (normalAverage_lip_le h hL hf),
    normalAverage_comp_lip h h' hu he hL hf,normalVariation_eq hu hL hf,normalVariation_eq h hL hf]
  ring

end FPP3
