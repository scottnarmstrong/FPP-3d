module

public import FPP3.Prism.LinearFourth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dimension-free second moments for the kernel and its vector derivative
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}


noncomputable def steinCost : ℝ := 2*(4+linearFourthCost)

theorem steinCost_nonneg : 0 ≤ steinCost := by
  have hh := linearFourthCost_nonneg
  unfold steinCost
  positivity

theorem normalStein_sq (ht : t ∈ Icc 0 u) (v x : ι → ℝ) :
    normalStein u t v x^2 ≤ 2*u^4*((∑ i, v i^2)^2 + normalLinear v x^4) := by
  have hh := steinKernel_bound ht (linearNormSq_nonneg v) (normalLinear v x)
  refine (sq_le_sq.mpr (hh.trans (le_abs_self _))).trans ?_
  nlinarith only [mul_nonneg (show 0 ≤ u^4 by positivity)
    (sq_nonneg ((∑ i, v i^2)-normalLinear v x^2))]

theorem normalSteinD_sq (ht : t ∈ Icc 0 u) (v w x : ι → ℝ) :
    normalSteinD u t v w x^2 ≤ 2*u^4*(4*(∑ i, v i^2)*(∑ i, w i^2) +
      normalLinear v x^2 * normalLinear w x^2) := by
  let V := ∑ i, v i^2
  let W := ∑ i, w i^2
  let a := steinV u t V (normalLinear v x) * (2 * normalLinear v w)
  let b := normalSteinX u t v x * normalLinear w x
  have ha : a^2 ≤ u^4 * (4*V*W) := by
    have hh := sq_le_sq.mpr ((steinV_bound ht (linearNormSq_nonneg v)
      (normalLinear v x)).trans (le_abs_self _))
    unfold a
    rw [mul_pow,mul_pow]
    refine (mul_le_mul hh (mul_le_mul_of_nonneg_left (normalLinear_bound_sq v w) (sq_nonneg 2))
      (by positivity) (sq_nonneg _)).trans_eq ?_
    unfold V W
    ring
  have hb : b^2 ≤ u^4 * (normalLinear v x^2 * normalLinear w x^2) := by
    have hh := sq_le_sq.mpr ((steinX_bound ht (linearNormSq_nonneg v)
      (normalLinear v x)).trans (le_abs_self _))
    unfold b
    rw [mul_pow]
    refine (mul_le_mul_of_nonneg_right hh (sq_nonneg _)).trans_eq ?_
    rw [mul_pow,sq_abs]
    ring
  change (a+b)^2 ≤ 2*u^4*(4*V*W + normalLinear v x^2*normalLinear w x^2)
  nlinarith only [ha,hb,sq_nonneg (a-b)]

theorem normalStein_energy (ht : t ∈ Icc 0 u) (v : ι → ℝ) :
    (∫ x, normalStein u t v x^2 ∂normalVector ι) ≤
      steinCost*u^4*(∑ i, v i^2)^2 := by
  have ha := testMoments_const (P := normalVector ι) ((∑ i, v i^2)^2)
  have hb := (testMoments_linear v).pow 4
  have hh := integral_mono (((bounded_normalStein ht v).moments _).2 2)
    ((ha.add hb).integrable.const_mul (2*u^4)) (normalStein_sq ht v)
  rw [integral_const_mul,integral_add ha.integrable hb.integrable,integral_const,
    probReal_univ,one_smul] at hh
  unfold steinCost
  linarith only [hh,mul_le_mul_of_nonneg_left (normalLinear_fourth v)
    (show (0:ℝ) ≤ u^4 by positivity),mul_nonneg (show (0:ℝ) ≤ u^4 by positivity)
      (sq_nonneg (∑ i, v i^2))]

theorem normalSteinD_energy (ht : t ∈ Icc 0 u) (v w : ι → ℝ) :
    (∫ x, normalSteinD u t v w x^2 ∂normalVector ι) ≤
      steinCost*u^4*(∑ i, v i^2)*(∑ i, w i^2) := by
  have ha := testMoments_const (P := normalVector ι) (4*(∑ i, v i^2)*(∑ i, w i^2))
  have hb := ((testMoments_linear v).pow 2).mul ((testMoments_linear w).pow 2)
  have hh := integral_mono ((moments_normalSteinD ht v w).2 2)
    ((ha.add hb).integrable.const_mul (2*u^4)) (normalSteinD_sq ht v w)
  rw [integral_const_mul,integral_add ha.integrable hb.integrable,integral_const,
    probReal_univ,one_smul] at hh
  unfold steinCost
  linarith only [hh,mul_le_mul_of_nonneg_left (normalLinear_mixed_fourth v w)
    (show (0:ℝ) ≤ u^4 by positivity)]

end FPP3
