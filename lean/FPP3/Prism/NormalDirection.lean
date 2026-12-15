module

public import FPP3.Prism.FirstVariation
public import FPP3.Prism.CorrelationDerivative
public import FPP3.Prism.LinearHeat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Differentiating a Gaussian average of a translated square-integrable function
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {D H : (ι → ℝ) → ℝ}

theorem normalVector_shift_first_error (hF : MemLp F 2 (normalVector ι))
    (hv : (∑ i, v i^2) ≤ 1) :
    |(∫ x, F (x+v) ∂normalVector ι) - (∫ x, F x ∂normalVector ι) -
      (∑ i, normalFirst F i * v i)| ≤ (∑ i, v i^2) * √(∫ x, F x^2 ∂normalVector ι) := by
  rw [normalVector_shift_linear hF]
  refine (integral_product_cauchy (normalTilt_remainder_memLp v) hF).trans
    (mul_le_mul_of_nonneg_right ?_ (sqrt_nonneg _))
  exact sqrt_le_iff.mpr ⟨Finset.sum_nonneg fun _ _ => sq_nonneg _,normalTilt_remainder_bound hv⟩

theorem normalVector_shift_deriv (hF : MemLp F 2 (normalVector ι)) (v : ι → ℝ) :
    HasDerivAt (fun h : ℝ => ∫ x, F (x+h • v) ∂normalVector ι)
      (∫ x, normalLinear v x * F x ∂normalVector ι) 0 := by
  let V := (∑ i, v i^2)
  have hv : 0 ≤ V := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hv' : 0 < 1+V := by positivity
  have he (h : ℝ) : (∑ i, (h • v) i^2) = h^2 * V := by
    simp only [Pi.smul_apply,smul_eq_mul,mul_pow,← Finset.mul_sum,V]
  refine hasDerivAt_of_quadratic_bound (a := 1/(1+V)) (K := V*√(∫ x, F x^2 ∂normalVector ι))
    (by positivity) fun h hh => ?_
  have hsmall : (∑ i, (h • v) i^2) ≤ 1 := by
    rw [he,← sq_abs,sq]
    have hz := (lt_div_iff₀ hv').mp hh
    have hz' : |h| ≤ 1 := by nlinarith only [hz,mul_nonneg (abs_nonneg h) hv]
    exact (mul_le_mul_of_nonneg_right (mul_le_of_le_one_left (abs_nonneg h) hz') hv).trans
      (by linarith only [hz,abs_nonneg h])
  have hu := normalVector_shift_first_error hF hsmall
  have hj : (∑ i, normalFirst F i * (h • v) i) =
      h * (∫ x, normalLinear v x * F x ∂normalVector ι) := by
    simp only [normalLinear,normalFirst_pair hF,Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by rw [Pi.smul_apply,smul_eq_mul]; ring
  rw [he,hj,mul_assoc] at hu
  simp only [zero_add,zero_smul,add_zero]
  exact hu

end FPP3
