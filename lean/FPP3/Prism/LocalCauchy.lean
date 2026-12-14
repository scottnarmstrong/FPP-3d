module

public import FPP3.Prism.FirstVariation
public import FPP3.Prism.ProjectionLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing a price by a centered function of a coordinate block
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {x u v : ι → ℝ} {L R : ℝ}
variable {r h t : ℝ}

theorem normalMix_zero_lip (hR : 0 ≤ R) (ht : UnobservedLipSq R S F) (x : ι → ℝ) :
    EuclideanLipSq R (fun y => F (normalMix (projectionLeft S 0) (projectionRight S 0) x y)) := by
  intro y z
  simp only [normalMix_zero]
  have hh : EqOn (gaussianSplice S x y) (gaussianSplice S x z) S := by
    intro i hi
    rw [gaussianSplice_left hi,gaussianSplice_left hi]
  refine (ht _ _ hh).trans (mul_le_mul_of_nonneg_left (Finset.sum_le_sum ?_) hR)
  intro i _
  by_cases hi : i ∈ S
  · rw [gaussianSplice_left hi,gaussianSplice_left hi,sub_self,zero_pow (by decide : 2 ≠ 0)]
    exact sq_nonneg _
  rw [gaussianSplice_right hi,gaussianSplice_right hi]

theorem local_test_integral (hf : Measurable F) (hi : MemLp F 2 (normalVector ι))
    (hg : Measurable G) (hj : MemLp G 2 (normalVector ι))
    (hd : DependsOn G Sᶜ) (hz : (∫ x, G x ∂normalVector ι) = 0) :
    (∫ x, G x * F x ∂normalVector ι) =
      ∫ z, G z.2 * normalResidual (projectionLeft S 0) (projectionRight S 0) F z ∂normalPairLaw ι := by
  have hh := projection_unit S le_rfl zero_le_one
  have hm : Measurable (fun x => G x * F x) := hg.mul hf
  have he (z : (ι → ℝ) × (ι → ℝ)) : G (normalMix (projectionLeft S 0) (projectionRight S 0) z.1 z.2) = G z.2 := by
    rw [normalMix_zero,dependsOn_splice_disjoint hd disjoint_compl_left]
  have hk : Integrable (fun z : (ι → ℝ) × (ι → ℝ) => G z.2 * F (normalMix (projectionLeft S 0) (projectionRight S 0) z.1 z.2))
      (normalPairLaw ι) := by
    have hu : Integrable (fun x => G x * F x) (normalVector ι) := hj.integrable_mul hi
    simpa only [he] using normalMix_integrable hh hu
  have hl := (normalAverage_integrable hh (hi.integrable (by norm_num))).mul_prod
    (hj.integrable (by norm_num))
  have hs (z : (ι → ℝ) × (ι → ℝ)) :
      G z.2 * normalResidual (projectionLeft S 0) (projectionRight S 0) F z =
      G z.2 * F (normalMix (projectionLeft S 0) (projectionRight S 0) z.1 z.2) - normalAverage (projectionLeft S 0) (projectionRight S 0) F z.1 * G z.2 := by
    rw [normalResidual,mul_sub,mul_comm (G z.2) (normalAverage _ _ _ _)]
  rw [← normalMix_integral hh hm]
  simp_rw [hs,he]
  rw [integral_sub hk hl,normalPairLaw,integral_prod_mul,hz,mul_zero,sub_zero]

theorem local_test_cauchy (hf : Measurable F) (hi : MemLp F 2 (normalVector ι))
    (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hg : Measurable G) (hj : MemLp G 2 (normalVector ι))
    (hd : DependsOn G Sᶜ) (hz : (∫ x, G x ∂normalVector ι) = 0) :
    |∫ x, G x * F x ∂normalVector ι| ≤
      √(∫ x, G x^2 ∂normalVector ι) * √((π/2)^2 * R) := by
  have he := normalMix_zero_lip hR ht
  have hc := normalResidual_centered (projectionLeft S 0) (projectionRight S 0) F
  have hh := slice_square_integrable (P := normalVector ι) hR
    (measurable_normalResidual _ _ hf) (normalResidual_lip _ _ he)
    (fun x => hc x ((euclideanLipSq_memLp hR (he x)).integrable (by norm_num)))
  have hp := measurePreserving_snd (μ := normalVector ι) (ν := normalVector ι)
  have hk : MemLp (fun z : (ι → ℝ) × (ι → ℝ) => G z.2) 2 (normalPairLaw ι) :=
    hj.comp_measurePreserving hp
  have hl : MemLp (normalResidual (projectionLeft S 0) (projectionRight S 0) F) 2 (normalPairLaw ι) :=
    (memLp_two_iff_integrable_sq (measurable_normalResidual _ _ hf).aestronglyMeasurable).mpr hh
  rw [local_test_integral hf hi hg hj hd hz]
  refine (integral_product_cauchy hk hl).trans (mul_le_mul ?_ ?_ (sqrt_nonneg _) (sqrt_nonneg _))
  · exact (congrArg Real.sqrt (preserving_integral_real hp
      (show Measurable (fun x => G x^2) from hg.pow_const _))).le
  exact sqrt_le_sqrt (normalVariation_le hR hf he)

end FPP3
