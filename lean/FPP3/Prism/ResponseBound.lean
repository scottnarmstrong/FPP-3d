module

public import FPP3.Prism.GridTests
public import FPP3.Prism.FieldResponse

/-!
# A uniform bound for simultaneous displacements

The response coefficients are nonnegative and their sum is bounded
by the height bound of a single test times the integral of the kernel.
No factor depending on the number of coordinates is needed.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}

theorem cellFamily_nonneg (hU : CellFamily s H I U) (hp : ∀ x, 0 ≤ f x)
    (i : BoxGrid M) (x : Pt 2) : 0 ≤ fieldResponse f (U i) x :=
  fieldResponse_nonneg hp (fun y => ((hU.2.2.2 i).1 y).1) x

theorem cellFamily_response_sum (hU : CellFamily s H I U) (hp : ∀ x, 0 ≤ f x)
    (x : Pt 2) : ∑ i, fieldResponse f (U i) x ≤ H * ∫ y, f y := by
  let g := IsotropicVariance.TestFunction.reflectTranslate f x
  have hi (i : BoxGrid M) : Integrable (fun y => g y * U i y) := integrable_test_mul _ _
  have hg := g.continuous.integrable_of_hasCompactSupport g.hasCompactSupport (μ := volume)
  have he : (∫ y, g y) = (∫ y, f y) := integral_sub_left_eq_self (⇑f) volume x
  calc
    _ = ∑ i, ∫ y, g y * U i y :=
      Finset.sum_congr rfl fun i _ => fieldResponse_integral f (U i) x
    _ = ∫ y, ∑ i, g y * U i y := (integral_finsetSum _ (fun i _ => hi i)).symm
    _ ≤ ∫ y, g y * H := by
      refine integral_mono (integrable_finsetSum _ fun i _ => hi i) (hg.mul_const H) fun y => ?_
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left (cellFamily_sum hU y) (hp _)
    _ = _ := by rw [integral_mul_const, he, mul_comm]

theorem cellFamily_shift_bound (hU : CellFamily s H I U) (hp : ∀ x, 0 ≤ f x)
    {v : BoxGrid M → ℝ} {d : ℝ} (hd : 0 ≤ d) (hv : ∀ i, |v i| ≤ d) (x : Pt 2) :
    |fieldShift f U v x| ≤ d * (H * ∫ y, f y) := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans (le_trans ?_
    (mul_le_mul_of_nonneg_left (cellFamily_response_sum hU hp x) hd))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  have hi := cellFamily_nonneg hU hp i x
  rw [abs_mul, abs_of_nonneg hi]
  exact mul_le_mul_of_nonneg_right (hv i) hi

theorem cellFamily_response_zero (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) {i : BoxGrid M} {x : Pt 2}
    (hx : 2 < dist x (boxPoint s i)) : fieldResponse f (U i) x = 0 :=
  fieldResponse_zero hf ((hU.2.2.2 i).2.1.trans
    (closedBall_subset_closedBall (by linarith))) hx

theorem cellFamily_shift_zero (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) {v : BoxGrid M → ℝ} {x : Pt 2}
    (hv : ∀ i, v i ≠ 0 → 2 < dist x (boxPoint s i)) : fieldShift f U v x = 0 := by
  refine Finset.sum_eq_zero fun i _ => ?_
  by_cases hh : v i = 0
  · rw [hh, zero_mul]
  rw [cellFamily_response_zero hU hs hf (hv i hh), mul_zero]

end FPP3
