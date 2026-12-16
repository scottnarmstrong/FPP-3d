module

public import Mathlib.MeasureTheory.Function.L2Space
import FPP3.Prism.GaussianShiftBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Bounding a family of orthogonal predictions by one second moment
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  [Fintype ι] {t : ι → Ω → ℝ} {Y : Ω → ℝ} {p R D X : ℝ}

theorem prediction_integrable_mul {Z : Ω → ℝ} (hY : MemLp Y 2 P) (hZ : MemLp Z 2 P) :
    Integrable (fun x => Y x * Z x) P := hY.integrable_mul hZ

theorem prediction_square_sum (ht : ∀ i, MemLp (t i) 2 P)
    (ho : ∀ i j, i ≠ j → (∫ x, t i x * t j x ∂P) = 0) :
    (∫ x, (∑ i, t i x) ^ 2 ∂P) = ∑ i, ∫ x, t i x ^ 2 ∂P := by
  classical
  have hs : MemLp (fun x => ∑ i, t i x) 2 P := memLp_finsetSum _ (fun i _ => ht i)
  simp_rw [pow_two]
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum _ (fun i _ => prediction_integrable_mul hs (ht i))]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp_rw [Finset.sum_mul]
  rw [integral_finsetSum _ (fun j _ => prediction_integrable_mul (ht j) (ht i)),
    Finset.sum_eq_single i (fun j _ hji => ho j i hji) (by simp)]

theorem prediction_bessel (hp : 0 < p) (hD : 0 ≤ D) (hX : 0 ≤ X)
    (hY : MemLp Y 2 P) (ht : ∀ i, MemLp (t i) 2 P)
    (ho : ∀ i j, i ≠ j → (∫ x, t i x * t j x ∂P) = 0)
    (hd : (∑ i, ∫ x, t i x ^ 2 ∂P) ≤ D * (R ^ 2 * X))
    (hl : p * X ≤ ∑ i, ∫ x, Y x * t i x ∂P) :
    X ≤ R ^ 2 / p ^ 2 * D * (∫ x, Y x ^ 2 ∂P) := by
  have hZ : 0 ≤ ∫ x, Y x ^ 2 ∂P := integral_nonneg fun _ => sq_nonneg _
  rcases hX.eq_or_lt with he | hx
  · rw [← he]
    positivity
  have hs : MemLp (fun x => ∑ i, t i x) 2 P := memLp_finsetSum _ (fun i _ => ht i)
  have hc := integral_product_cauchy hY hs
  simp_rw [Finset.mul_sum] at hc
  rw [integral_finsetSum _ (fun i _ => prediction_integrable_mul hY (ht i)), prediction_square_sum ht ho] at hc
  have hu := (hl.trans (le_abs_self _)).trans (hc.trans
    (mul_le_mul_of_nonneg_left (sqrt_le_sqrt hd) (sqrt_nonneg _)))
  have hsq := pow_le_pow_left₀ (mul_nonneg hp.le hx.le) hu 2
  rw [mul_pow (√_), sq_sqrt hZ, sq_sqrt (by positivity)] at hsq
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  apply (mul_le_mul_iff_right₀ hx).mp
  linarith only [hsq]

end FPP3
