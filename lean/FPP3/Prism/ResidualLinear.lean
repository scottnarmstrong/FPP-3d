module

public import FPP3.Prism.ResidualMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Algebra of the two-continuation error
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M t : ℝ}
variable {K α : ℝ}

theorem euclideanLipSq_sub (hf : EuclideanLipSq L F) (hg : EuclideanLipSq R G) :
    EuclideanLipSq (2*(L+R)) (fun x => F x-G x) := by
  intro x y
  linarith only [hf x y,hg x y,sq_nonneg (F x - F y + (G x - G y))]

theorem euclideanLipSq_scale (hf : EuclideanLipSq L F) (t : ℝ) :
    EuclideanLipSq (t^2*L) (fun x => t * F x) := by
  intro x y
  rw [← mul_sub,mul_pow,mul_assoc]
  exact mul_le_mul_of_nonneg_left (hf x y) (sq_nonneg _)

theorem normalResidual_sub (h : ∀ i, a i^2 + b i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (hg : EuclideanLipSq R G)
    (z : (ι → ℝ) × (ι → ℝ)) :
    normalResidual a b (fun x => F x-G x) z =
      normalResidual a b F z - normalResidual a b G z := by
  simp only [normalResidual,normalAverage]
  rw [integral_sub (normalMix_right_integrable h hL hf z.1)
    (normalMix_right_integrable h hR hg z.1)]
  ring

theorem normalMeanDeviation_scale (a b : ι → ℝ) (F : (ι → ℝ) → ℝ) (t : ℝ) :
    normalMeanDeviation a b (fun x => t*F x) = |t| * normalMeanDeviation a b F := by
  have he (z) : normalResidual a b (fun x => t*F x) z = t*normalResidual a b F z := by
    simp only [normalResidual,normalAverage,integral_const_mul,mul_sub]
  simp only [normalMeanDeviation,he,abs_mul,integral_const_mul]

theorem normalMeanDeviation_sub (h : ∀ i, a i^2 + b i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (hg : EuclideanLipSq R G) :
    normalMeanDeviation a b (fun x => F x-G x) ≤ normalMeanDeviation a b F + normalMeanDeviation a b G := by
  have hi := normalResidual_integrable h ((euclideanLipSq_memLp hL hf).integrable (by norm_num))
  have hj := normalResidual_integrable h ((euclideanLipSq_memLp hR hg).integrable (by norm_num))
  have hz : Integrable (fun z => |normalResidual a b F z| + |normalResidual a b G z|)
      (normalPairLaw ι) := hi.abs.add hj.abs
  have he : Integrable (fun z => normalResidual a b F z - normalResidual a b G z)
      (normalPairLaw ι) := hi.sub hj
  unfold normalMeanDeviation
  simp_rw [normalResidual_sub h hL hf hR hg]
  rw [← integral_add (show Integrable (fun z => |normalResidual a b F z|)
    (normalPairLaw ι) from hi.abs) (show Integrable (fun z => |normalResidual a b G z|)
    (normalPairLaw ι) from hj.abs)]
  exact integral_mono he.abs hz fun _ => abs_sub _ _

theorem normalMeanDeviation_compare (h : ∀ i, a i^2 + b i^2 = 1) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (hg : EuclideanLipSq R G) :
    normalMeanDeviation a b F ≤ normalMeanDeviation a b G +
      2*(∫ x, |G x-F x| ∂normalVector ι) := by
  have hh := euclideanLipSq_sub hg hf
  have ht : 0 ≤ 2*(R+L) := by positivity
  have hu := normalMeanDeviation_sub h hR hg ht hh
  have he : (fun x => G x - (G x-F x)) = F := by funext x; ring
  rw [he] at hu
  exact hu.trans (add_le_add_right
    (normalMeanDeviation_L1 h (euclideanLipSq_lipschitz ht hh).continuous.measurable
      ((euclideanLipSq_memLp ht hh).integrable (by norm_num))) _)

end FPP3
