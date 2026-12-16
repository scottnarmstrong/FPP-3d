module

public import FPP3.Prediction.Bessel
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic.Ring

/-!
# Grouping tests by their later slot

There are at most `R` destinations from each marker and at most `R`
markers pointing to each destination. Each of these counts contributes
one factor to the bound on the sum of squares.
-/

@[expose] public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {ι Ω : Type*} [Fintype ι] [DecidableEq ι] {N : ι → Finset ι}
    {w : ι → Ω → ℝ} {R : ℝ}

/-- The predecessors of a test. -/
def predictionBefore (N : ι → Finset ι) (k : ι) : Finset ι :=
  Finset.univ.filter fun i => k ∈ N i

/-- Total weight of the predictions arriving at one test. -/
noncomputable def predictionGroup (N : ι → Finset ι) (w : ι → Ω → ℝ) (k : ι) (x : Ω) : ℝ :=
  ∑ i ∈ predictionBefore N k, w i x

theorem prediction_switch (N : ι → Finset ι) (f : ι → ι → ℝ) :
    (∑ i, ∑ k ∈ N i, f i k) = ∑ k, ∑ i ∈ predictionBefore N k, f i k := by
  unfold predictionBefore
  simp_rw [Finset.sum_filter]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => by rw [Finset.sum_ite_mem, Finset.univ_inter]

variable [MeasurableSpace Ω] {P : Measure Ω}

theorem predictionGroup_memLp (N : ι → Finset ι) (hw : ∀ i, MemLp (w i) 2 P) (k : ι) :
    MemLp (predictionGroup N w k) 2 P :=
  memLp_finsetSum _ (fun i _ => hw i)

theorem predictionGroup_sq (hw : ∀ i, MemLp (w i) 2 P)
    (hR : 0 ≤ R) (hn : ∀ i, ((N i).card : ℝ) ≤ R)
    (hp : ∀ k, ((predictionBefore N k).card : ℝ) ≤ R) :
    (∑ k, ∫ x, predictionGroup N w k x ^ 2 ∂P) ≤ R ^ 2 * ∑ i, ∫ x, w i x ^ 2 ∂P := by
  calc
    _ ≤ ∑ k, R * ∑ i ∈ predictionBefore N k, ∫ x, w i x ^ 2 ∂P := by
      refine Finset.sum_le_sum fun k _ => ?_
      have hi (i : ι) (_ : i ∈ predictionBefore N k) := (hw i).integrable_sq
      rw [← integral_finsetSum _ hi, ← integral_const_mul]
      refine integral_mono (predictionGroup_memLp N hw k).integrable_sq
        ((integrable_finsetSum _ hi).const_mul _) fun x => ?_
      exact sq_sum_le_card_mul_sum_sq.trans
        (mul_le_mul_of_nonneg_right (hp k) (Finset.sum_nonneg fun _ _ => sq_nonneg _))
    _ = R * ∑ i, ∑ _k ∈ N i, ∫ x, w i x ^ 2 ∂P := by
      rw [← Finset.mul_sum, prediction_switch N (fun i _ => ∫ x, w i x ^ 2 ∂P)]
    _ ≤ R * ∑ i, R * ∫ x, w i x ^ 2 ∂P := by
      refine mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => ?_) hR
      rw [Finset.sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (hn i) (integral_nonneg fun _ => sq_nonneg _)
    _ = _ := by rw [← Finset.mul_sum, ← mul_assoc, pow_two]

end FPP3
