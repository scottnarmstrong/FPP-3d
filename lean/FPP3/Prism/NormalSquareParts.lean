module

public import FPP3.Prism.NormalShiftSquare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian integration by parts on a linear form times a square
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {D H : (ι → ℝ) → ℝ}

theorem linear_square_bound {A Y X V : ℝ} (hV : 0 ≤ V)
    (hX : |X| ≤ M) :
    |V*Y^2 + A*(2*Y*X)| ≤ V*Y^2 + M*(A^2 + Y^2) := by
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · exact (abs_of_nonneg (mul_nonneg hV (sq_nonneg _))).le
  rw [abs_mul,abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
  have he : |A| * (2 * |Y|) ≤ A^2+Y^2 := by
    linarith only [sq_nonneg (|A| - |Y|),sq_abs A,sq_abs Y]
  exact (le_of_eq (by ring)).trans (mul_le_mul hX he
    (by positivity) ((abs_nonneg _).trans hX))

theorem normalLinear_square_envelope (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hM : 0 ≤ M) (hb : ∀ x, |D x| ≤ M) (v : ι → ℝ) :
    ∃ B : (ι → ℝ) → ℝ, Integrable B (normalVector ι) ∧
      ∀ x (t : ℝ), |t| < 1 → |(fun x => (∑ i, v i^2) * F x ^ 2 + normalLinear v x * (2 * F x * D x)) (x+t • v)| ≤ B x := by
  have hv : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  obtain ⟨B,hB,hb'⟩ := euclideanLipSq_shift_envelope hL hf v
  obtain ⟨C,hC,hc'⟩ := euclideanLipSq_shift_envelope hv (normalLinear_lip v) v
  refine ⟨_,(hB.const_mul (∑ i, v i^2)).add ((hC.add hB).const_mul M),?_⟩
  intro x t ht
  exact (linear_square_bound hv (hb _)).trans (add_le_add
    (mul_le_mul_of_nonneg_left (hb' x t ht) hv)
    (mul_le_mul_of_nonneg_left (add_le_add (hc' x t ht) (hb' x t ht)) hM))

theorem normalLinear_square_parts (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hD : Measurable D) (hd : ∀ x, HasLineDerivAt ℝ F (D x) x v)
    (hM : 0 ≤ M) (hb : ∀ x, |D x| ≤ M) :
    (∫ x, normalLinear v x * (normalLinear v x * F x ^ 2) ∂normalVector ι) =
      (∫ x, (∑ i, v i^2) * F x ^ 2 + normalLinear v x * (2 * F x * D x) ∂normalVector ι) ∧
    Integrable (fun x => (∑ i, v i^2) * F x ^ 2 + normalLinear v x * (2 * F x * D x)) (normalVector ι) := by
  have hv : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hn := (euclideanLipSq_lipschitz hv (normalLinear_lip v)).continuous.measurable
  have hd' : Measurable (fun x => (∑ i, v i^2) * F x ^ 2 + normalLinear v x * (2 * F x * D x)) := by fun_prop
  obtain ⟨B,hB,hb'⟩ := normalLinear_square_envelope hL hf hM hb v
  refine ⟨normalVector_parts (hn.mul (hm.pow_const 2)) (normalLinear_square_memLp hL hf v)
    hd' (normalLinear_square_line hd) hB hb',?_⟩
  refine hB.mono' hd'.aestronglyMeasurable (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs]
  simpa only [zero_smul,add_zero] using hb' x 0 (by norm_num)

end FPP3
