module

public import FPP3.Prism.WindowResponse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First absolute moments of the two-continuation error
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M t : ℝ}

noncomputable def normalMeanDeviation (a b : ι → ℝ) (F : (ι → ℝ) → ℝ) : ℝ :=
  ∫ z, |normalResidual a b F z| ∂normalPairLaw ι

theorem normalResidual_integrable (h : ∀ i, a i^2 + b i^2 = 1) (hi : Integrable F (normalVector ι)) :
    Integrable (normalResidual a b F) (normalPairLaw ι) :=
  (normalMix_integrable h hi).sub ((normalAverage_integrable h hi).comp_fst (normalVector ι))

theorem normalResidual_memLp (h : ∀ i, a i^2 + b i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    MemLp (normalResidual a b F) 2 (normalPairLaw ι) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hh := normalMix_right_lip hL hf a
    (show ∀ i, b i^2 ≤ 1 from fun i => by linarith only [h i,sq_nonneg (a i)])
  exact (memLp_two_iff_integrable_sq (measurable_normalResidual a b hm).aestronglyMeasurable).mpr
    (slice_square_integrable (P := normalVector ι) (by positivity)
      (measurable_normalResidual a b hm) (normalResidual_lip a b hh)
      (fun x => normalResidual_centered _ _ _ x (normalMix_right_integrable h hL hf x)))

theorem normalMeanDeviation_le (h : ∀ i, a i^2 + b i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    normalMeanDeviation a b F ≤ √(normalVariation a b F) := by
  have hv := variance_nonneg (X := fun z => |normalResidual a b F z|) (μ := normalPairLaw ι)
  have hi : MemLp (fun z => |normalResidual a b F z|) 2 (normalPairLaw ι) :=
    (normalResidual_memLp h hL hf).abs
  rw [variance_eq_sub hi] at hv
  simp only [Pi.pow_apply,sq_abs] at hv
  refine (le_sqrt (integral_nonneg (fun _ => abs_nonneg _)) (normalVariation_nonneg _ _ _)).mpr ?_
  exact sub_nonneg.mp hv

theorem normalMeanDeviation_L1 (h : ∀ i, a i^2 + b i^2 = 1) (hf : Measurable F) (hi : Integrable F (normalVector ι)) :
    normalMeanDeviation a b F ≤ 2*(∫ x, |F x| ∂normalVector ι) := by
  have hm : Measurable (fun x => |F x|) := by simpa only [Real.norm_eq_abs] using hf.norm
  have hh := normalMix_integrable h hi
  have hj : Integrable (fun z : (ι → ℝ) × (ι → ℝ) =>
      normalAverage a b (fun x => |F x|) z.1) (normalPairLaw ι) :=
    (normalAverage_integrable h hi.abs).comp_fst (normalVector ι)
  have he (z : (ι → ℝ) × (ι → ℝ)) : |normalResidual a b F z| ≤
      |F (normalMix a b z.1 z.2)| + normalAverage a b (fun x => |F x|) z.1 :=
    (abs_sub _ _).trans (add_le_add_right abs_integral_le_integral_abs _)
  have hk : Integrable (fun z => |F (normalMix a b z.1 z.2)| +
      normalAverage a b (fun x => |F x|) z.1) (normalPairLaw ι) := hh.abs.add hj
  refine (integral_mono (normalResidual_integrable h hi).abs hk he).trans_eq ?_
  have hl : Integrable (fun z => |F (normalMix a b z.1 z.2)|) (normalPairLaw ι) := hh.abs
  rw [integral_add hl hj,normalMix_integral h hm,normalPairLaw,integral_prod _ hj]
  simp only [integral_const,probReal_univ,one_smul,normalAverage_integral h hm hi.abs,two_mul]

theorem normalVariation_bounded (h : ∀ i, a i^2 + b i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hb : ∀ x, |F x| ≤ M) :
    normalVariation a b F ≤ 2*M*normalMeanDeviation a b F := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi := normalResidual_memLp h hL hf
  rw [normalVariation,normalMeanDeviation,← integral_const_mul]
  have hj : Integrable (fun z => 2*M*|normalResidual a b F z|) (normalPairLaw ι) :=
    (hi.integrable (by norm_num)).abs.const_mul _
  refine integral_mono hi.integrable_sq hj fun z => ?_
  have he : |normalResidual a b F z| ≤ 2*M := by
    rw [normalResidual,two_mul]
    exact (abs_sub _ _).trans (add_le_add (hb _) (normalAverage_abs_le _ _ hm hb _))
  rw [← sq_abs,sq]
  exact mul_le_mul_of_nonneg_right he (abs_nonneg _)

end FPP3
