module

public import FPP3.Prism.NormalSlice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform second-order error estimate before averaging
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

theorem normalSlice_shift_error (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (ht : 0 ≤ t) (ht' : t < 1)
    (h : ℝ) (z x : ι → ℝ) :
    |(∫ v, normalSlice t F z (v+(h/(1-t)) • x) ∂normalVector ι) - (∫ v, normalSlice t F z v ∂normalVector ι) - (h/(1-t))*(∑ i, x i * normalFirst (normalSlice t F z) i)| ≤
      h^2 * (((√L + √((π/2)^2*L)) / (1-t)^2) * (∑ i, x i^2)) := by
  have hh := normal_global_linear hL (normalSlice_lip hL hf ht ht' z) ((h/(1-t)) • x)
  have he : (∑ i, normalFirst (normalSlice t F z) i * ((h/(1-t)) • x) i) =
      (h/(1-t))*(∑ i, x i * normalFirst (normalSlice t F z) i) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [Pi.smul_apply,smul_eq_mul]; ring
  have hu : (∑ i, ((h/(1-t)) • x) i^2) = (h/(1-t))^2*(∑ i, x i^2) := by
    simp only [Pi.smul_apply,smul_eq_mul,mul_pow,Finset.mul_sum]
  rw [he,hu,div_pow h] at hh
  exact hh.trans_eq (by ring)

theorem normalSlice_approximation (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hr : ∀ x, |F x| ≤ R) (ht : 0 ≤ t) (ht' : t < 1) (hh : |h| < 1-t)
    (z x : ι → ℝ) :
    |(∫ v, F (√t • z + (h/√(1-t)) • x + √(1-t-(h/√(1-t))^2) • v) ∂normalVector ι) - (∫ v, normalSlice t F z v ∂normalVector ι) -
      (h/(1-t))*(∑ i, x i * normalFirst (normalSlice t F z) i)| ≤
      h^2 * (√L * normalLength ι / ((1-t)*√(1-t)) + (√L + √((π/2)^2*L)) / (1-t)^2 * (∑ i, x i^2)) := by
  have hs := normalSlice_scale_error hL hf hr ht' hh z x
  have ht'' := normalSlice_shift_error hL hf ht ht' h z x
  rw [show (∫ v, F (√t • z + (h/√(1-t)) • x + √(1-t-(h/√(1-t))^2) • v) ∂normalVector ι) - (∫ v, normalSlice t F z v ∂normalVector ι) - (h/(1-t))*(∑ i, x i * normalFirst (normalSlice t F z) i) =
    ((∫ v, F (√t • z + (h/√(1-t)) • x + √(1-t-(h/√(1-t))^2) • v) ∂normalVector ι) - (∫ v, normalSlice t F z (v+(h/(1-t)) • x) ∂normalVector ι)) +
      ((∫ v, normalSlice t F z (v+(h/(1-t)) • x) ∂normalVector ι) - (∫ v, normalSlice t F z v ∂normalVector ι) - (h/(1-t))*(∑ i, x i * normalFirst (normalSlice t F z) i)) by ring]
  exact (abs_add_le _ _).trans ((add_le_add hs ht'').trans_eq (by ring))

end FPP3
