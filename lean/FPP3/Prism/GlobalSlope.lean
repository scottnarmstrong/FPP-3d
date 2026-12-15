module

public import FPP3.Prism.CorrelationPerturbation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A dimension-free quadratic estimate for every translation
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

theorem normalFirst_lip_sq (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    (∑ i, normalFirst F i^2) ≤ (π/2)^2 * L :=
  normalFirst_local_sq (euclideanLipSq_lipschitz hL hf).continuous.measurable
    (euclideanLipSq_memLp hL hf) hL (S := ∅) (fun x y _ => hf x y)
      Finset.univ (fun _ _ h => h)

theorem normalFirst_lip_pair (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (v : ι → ℝ) :
    |∑ i, normalFirst F i * v i| ≤ √((π/2)^2*L) * √(∑ i, v i^2) := by
  rw [← sqrt_mul (by positivity),← sqrt_sq_eq_abs]
  exact sqrt_le_sqrt ((Finset.sum_mul_sq_le_sq_mul_sq _ _ _).trans
    (mul_le_mul_of_nonneg_right (normalFirst_lip_sq hL hf) (Finset.sum_nonneg fun _ _ => sq_nonneg _)))

theorem normal_lip_shift (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (v : ι → ℝ) :
    |(∫ x, F (x+v) ∂normalVector ι) - (∫ x, F x ∂normalVector ι)| ≤
      √L * √(∑ i, v i^2) := by
  have hi := (euclideanLipSq_memLp hL hf).integrable (by norm_num)
  have hj := (euclideanLipSq_memLp hL (euclideanLipSq_translate hf v)).integrable (by norm_num)
  rw [← integral_sub hj hi,← sqrt_mul hL]
  have hh := integral_mono (hj.sub hi).abs (integrable_const (√(L*(∑ i, v i^2))))
    (fun x => forwardDifference_abs (S := ∅) (fun x y _ => hf x y) (fun i h => h.elim) x)
  rw [integral_const,probReal_univ,one_smul] at hh
  exact abs_integral_le_integral_abs.trans hh

theorem normal_global_linear (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (v : ι → ℝ) :
    |(∫ x, F (x+v) ∂normalVector ι) - (∫ x, F x ∂normalVector ι) -
      (∑ i, normalFirst F i * v i)| ≤ (√L + √((π/2)^2*L)) * (∑ i, v i^2) := by
  have hn : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  rcases le_total (∑ i, v i^2) 1 with h|h
  · have hh := normalVector_local_linear (S := ∅)
      (euclideanLipSq_lipschitz hL hf).continuous.measurable (euclideanLipSq_memLp hL hf)
      hL (fun x y _ => hf x y) (fun i h => h.elim) h
    linarith only [hh,mul_nonneg (sqrt_nonneg L) hn]
  have hu : √(∑ i, v i^2) ≤ (∑ i, v i^2) :=
    (sqrt_le_iff.mpr ⟨hn,by rw [sq]; exact le_mul_of_one_le_right hn h⟩)
  refine (abs_sub _ _).trans
    ((add_le_add (normal_lip_shift hL hf v) (normalFirst_lip_pair hL hf v)).trans ?_)
  rw [← add_mul]
  exact mul_le_mul_of_nonneg_left hu (by positivity)

end FPP3
