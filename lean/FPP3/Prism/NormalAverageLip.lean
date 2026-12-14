module

public import FPP3.Prism.NormalSemigroup
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lipschitz estimates for restricted Gaussian observations
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

theorem normalMix_right_lip (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (a : ι → ℝ) (hb : ∀ i, b i^2 ≤ R) (x : ι → ℝ) :
    EuclideanLipSq (L*R) (fun y => F (normalMix a b x y)) := by
  intro y z
  refine (hf _ _).trans ?_
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ hL
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  simp only [normalMix,Pi.add_apply,Pi.mul_apply,add_sub_add_left_eq_sub,← mul_sub,mul_pow]
  exact mul_le_mul_of_nonneg_right (hb i) (sq_nonneg _)

theorem normalMix_left_lip (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ha : ∀ i, a i^2 ≤ R) (b : ι → ℝ) (y : ι → ℝ) :
    EuclideanLipSq (L*R) (fun x => F (normalMix a b x y)) := by
  have he (x) : normalMix a b x y = normalMix b a y x := add_comm _ _
  simp_rw [he]
  exact normalMix_right_lip hL hf b ha y

theorem normalMix_right_integrable (h : ∀ i, a i^2 + b i^2 = 1)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (x : ι → ℝ) :
    Integrable (fun y => F (normalMix a b x y)) (normalVector ι) := by
  have hb (i) : b i^2 ≤ 1 := by linarith only [h i,sq_nonneg (a i)]
  exact (euclideanLipSq_memLp (by positivity)
    (normalMix_right_lip hL hf a hb x)).integrable (by norm_num)

theorem normalAverage_lip (h : ∀ i, a i^2 + b i^2 = 1)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ha : ∀ i, a i^2 ≤ R) :
    EuclideanLipSq (L*R) (normalAverage a b F) :=
  projectInput_lipschitz (P := normalVector ι) (G := fun z => F (normalMix a b z.1 z.2))
    (mul_nonneg hL hR) (normalMix_right_integrable h hL hf) (normalMix_left_lip hL hf ha b)

theorem normalAverage_lip_le (h : ∀ i, a i^2 + b i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    EuclideanLipSq L (normalAverage a b F) := by
  have ha (i) : a i^2 ≤ 1 := by linarith only [h i,sq_nonneg (b i)]
  simpa only [mul_one] using normalAverage_lip h hL hf zero_le_one ha

theorem normalAverage_comp_lip (h : ∀ i, a i^2 + b i^2 = 1)
    (h' : ∀ i, c i^2 + d i^2 = 1) (hu : ∀ i, u i^2 + v i^2 = 1) (he : ∀ i, a i * c i = u i)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    normalAverage c d (normalAverage a b F) = normalAverage u v F := by
  funext x
  exact normalAverage_comp_apply h h' hu he (euclideanLipSq_lipschitz hL hf).continuous.measurable x
    (normalMix_right_integrable hu hL hf x)

theorem normalAverage_abs_le (a b : ι → ℝ) (hf : Measurable F) (hb : ∀ x, |F x| ≤ R)
    (x : ι → ℝ) : |normalAverage a b F x| ≤ R := by
  let G := fun y => F (normalMix a b x y)
  have hg : Measurable G :=
    hf.comp ((measurable_normalMix a b).comp (measurable_prodMk_left (x := x)))
  have hi : Integrable G (normalVector ι) := Integrable.of_bound hg.aestronglyMeasurable R
    (ae_of_all _ fun y => by rw [Real.norm_eq_abs]; exact hb _)
  have he := integral_mono hi.abs (integrable_const R) (fun _ => hb _)
  change |∫ y, G y ∂normalVector ι| ≤ R
  simpa only [integral_const,probReal_univ,one_smul] using abs_integral_le_integral_abs.trans he

end FPP3
