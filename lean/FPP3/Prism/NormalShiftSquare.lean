module

public import FPP3.Prism.NormalPowers
public import FPP3.Prism.NormalParts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Envelopes for shifts and products of Gaussian observables
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {D H : (ι → ℝ) → ℝ}

theorem euclideanLipSq_shift_square (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (x v : ι → ℝ) {t : ℝ} (ht : |t| < 1) :
    F (x+t • v) ^ 2 ≤ 2 * F x ^ 2 + 2 * L * (∑ i, v i^2) := by
  have he := hf (x+t • v) x
  simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,add_sub_cancel_left,mul_pow,← Finset.mul_sum] at he
  have hv : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have ht' : t^2 ≤ 1 := by rw [← sq_abs]; exact pow_le_one₀ (abs_nonneg _) ht.le
  have hs := he.trans (mul_le_mul_of_nonneg_left (mul_le_of_le_one_left hv ht') hL)
  linarith only [hs,sq_nonneg (F (x+t • v) - 2*F x)]

theorem euclideanLipSq_shift_envelope (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (v : ι → ℝ) :
    ∃ B : (ι → ℝ) → ℝ, Integrable B (normalVector ι) ∧
      ∀ x (t : ℝ), |t| < 1 → F (x+t • v)^2 ≤ B x :=
  ⟨_, ((euclideanLipSq_pow hL hf 2).const_mul 2).add (integrable_const (2*L*(∑ i, v i^2))),
    fun x _ ht => euclideanLipSq_shift_square hL hf x v ht⟩

theorem normalLinear_square_memLp (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (v : ι → ℝ) :
    MemLp (fun x => normalLinear v x * F x ^ 2) 2 (normalVector ι) := by
  have hv : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hn := (euclideanLipSq_lipschitz hv (normalLinear_lip v)).continuous.measurable
  apply (memLp_two_iff_integrable_sq (hn.mul (hm.pow_const 2)).aestronglyMeasurable).mpr
  have hi := (euclideanLipSq_pow_memLp hv (normalLinear_lip v) 2).integrable_mul
    (euclideanLipSq_pow_memLp hL hf 4)
  simpa only [Pi.mul_apply,Pi.pow_apply,mul_pow,← pow_mul,show 2*2=4 by decide] using! hi

theorem normalLinear_line (x v : ι → ℝ) :
    HasLineDerivAt ℝ (normalLinear v) (∑ i, v i^2) x v := by
  have he (t : ℝ) : normalLinear v (x+t • v) = normalLinear v x + t*(∑ i, v i^2) := by
    simp only [normalLinear,Pi.add_apply,Pi.smul_apply,smul_eq_mul,Finset.mul_sum,
      ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun _ _ => by ring
  unfold HasLineDerivAt
  simp_rw [he]
  simpa using (((hasDerivAt_id' (0:ℝ)).mul_const (∑ i, v i^2)).const_add (normalLinear v x))

theorem normalLinear_square_line (hd : ∀ x, HasLineDerivAt ℝ F (D x) x v) (x : ι → ℝ) :
    HasLineDerivAt ℝ (fun x => normalLinear v x * F x ^ 2)
      ((∑ i, v i^2) * F x ^ 2 + normalLinear v x * (2 * F x * D x)) x v := by
  have hf := hd x
  have hv := normalLinear_line x v
  unfold HasLineDerivAt at *
  simpa using! hv.mul (hf.pow 2)

end FPP3
