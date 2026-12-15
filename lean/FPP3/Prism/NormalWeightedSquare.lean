module

public import FPP3.Prism.NormalSquareParts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Multiplication by a Gaussian linear form in the first Sobolev norm
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {D H : (ι → ℝ) → ℝ}

theorem normalLinear_weight_integrable (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (v : ι → ℝ) :
    Integrable (fun x => normalLinear v x ^ 2 * F x ^ 2) (normalVector ι) := by
  have hv : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  exact (euclideanLipSq_pow_memLp hv (normalLinear_lip v) 2).integrable_mul
    (euclideanLipSq_pow_memLp hL hf 2)

theorem normalLinear_weighted_square (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hD : Measurable D) (hd : ∀ x, HasLineDerivAt ℝ F (D x) x v)
    (hM : 0 ≤ M) (hb : ∀ x, |D x| ≤ M) :
    (∫ x, normalLinear v x ^ 2 * F x ^ 2 ∂normalVector ι) ≤
      2 * (∑ i, v i^2) * (∫ x, F x ^ 2 ∂normalVector ι) + 4 * (∫ x, D x ^ 2 ∂normalVector ι) := by
  obtain ⟨he,hi⟩ := normalLinear_square_parts hL hf hD hd hM hb
  have ht := ((euclideanLipSq_pow hL hf 2).const_mul (2*(∑ i, v i^2)))
  have hu : Integrable (fun x => D x ^ 2) (normalVector ι) :=
    Integrable.of_bound (hD.pow_const _).aestronglyMeasurable (M^2)
      (ae_of_all _ fun x => by
        rw [Real.norm_eq_abs,abs_pow]
        exact pow_le_pow_left₀ (abs_nonneg _) (hb x) 2)
  have hj : Integrable (fun x => normalLinear v x * (normalLinear v x * F x ^ 2)) (normalVector ι) :=
    (normal_projection_memLp v).integrable_mul (normalLinear_square_memLp hL hf v)
  have hx := integral_mono ((hi.const_mul 2).sub hj) (ht.add (hu.const_mul 4))
    (fun x => by
      simp only [Pi.sub_apply,Pi.add_apply]
      linarith only [sq_nonneg (normalLinear v x * F x - 2*D x)])
  simp only [Pi.sub_apply,Pi.add_apply] at hx
  rw [integral_sub (hi.const_mul 2) hj,integral_const_mul,
    integral_add ht (hu.const_mul 4),integral_const_mul,integral_const_mul,← he] at hx
  have hq : (∫ x, normalLinear v x * (normalLinear v x * F x ^ 2) ∂normalVector ι) = (∫ x, normalLinear v x ^ 2 * F x ^ 2 ∂normalVector ι) := by
    refine integral_congr_ae (ae_of_all _ fun _ => ?_)
    ring
  rw [hq] at hx
  linarith only [hx]

end FPP3
