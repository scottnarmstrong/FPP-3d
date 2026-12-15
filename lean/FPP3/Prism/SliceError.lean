module

public import FPP3.Prism.SliceFirstPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform quadratic correlation error after the conditional integration
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

noncomputable def correlationCost (ι : Type*) [Fintype ι] (L M t : ℝ) : ℝ :=
  M * (√L * normalLength ι / ((1-t)*√(1-t)) + (√L + √((π/2)^2*L)) / (1-t)^2 * normalLengthSq ι)

theorem sliceResponse_zero (t : ℝ) (F : (ι → ℝ) → ℝ) (z x : ι → ℝ) :
    sliceResponse t 0 F z x = (∫ v, normalSlice t F z v ∂normalVector ι) := by
  simp only [sliceResponse,normalSlice,mixNormals,zero_div,zero_smul,add_zero,
    zero_pow (show 2 ≠ 0 by decide),sub_zero]

theorem sliceResponse_weighted (hb : ∀ x, |q x| ≤ M)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hr : ∀ x, |F x| ≤ R) (ht : 0 ≤ t) (ht' : t < 1) (hh : |h| < 1-t)
    (z x : ι → ℝ) :
    |normalSlice t q z x * sliceResponse t h F z x -
      normalSlice t q z x * sliceResponse t 0 F z x -
      (h/(1-t)) * ((∑ i, x i * normalFirst (normalSlice t F z) i) * normalSlice t q z x)| ≤
      h^2 * M * (√L * normalLength ι / ((1-t)*√(1-t)) + (√L + √((π/2)^2*L)) / (1-t)^2 * (∑ i, x i^2)) := by
  rw [sliceResponse_zero,← mul_sub,mul_comm (normalSlice t q z x),
    ← mul_assoc,← sub_mul,abs_mul]
  have he := normalSlice_approximation hL hf hr ht ht' hh z x
  exact (mul_le_mul he (hb _) (abs_nonneg _) ((abs_nonneg _).trans he)).trans_eq (by ring)

theorem sliceProduct_error (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hr : ∀ x, |F x| ≤ R)
    (ht : 0 ≤ t) (ht' : t < 1) (hh : |h| < 1-t) (z : ι → ℝ) :
    |sliceProduct q F t h z - sliceProduct q F t 0 z - (h/(1-t))*sliceFirstPair q F t z| ≤
      h^2 * correlationCost ι L M t := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi : Integrable (fun x : ι → ℝ => (√L * normalLength ι / ((1-t)*√(1-t)) + (√L + √((π/2)^2*L)) / (1-t)^2 * (∑ i, x i^2))) (normalVector ι) :=
    (integrable_const _).add ((normalVector_integrable_squares ι).const_mul _)
  have he := integral_approximation (sliceProduct_integrable hq hb hm hr t h z)
    (sliceProduct_integrable hq hb hm hr t 0 z)
    (sliceFirstProduct_integrable hq hb F t z) hi (sliceResponse_weighted hb hL hf hr ht ht' hh z)
  rw [sliceFirstPair_eq hq hb F t z,integral_add (integrable_const _)
    ((normalVector_integrable_squares ι).const_mul _),integral_const,probReal_univ,one_smul,
    integral_const_mul,mul_assoc] at he
  exact he

end FPP3
