module

public import FPP3.Prediction.Neighbors
import Mathlib.Tactic.Ring

/-!
# From a cover by later events to a lower bound for the predictions
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {ι Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {A : Set Ω} {B : ι → Set Ω} {f : Ω → ℝ} {S : Finset ι}

theorem prediction_cover (hA : MeasurableSet A) (hB : ∀ k, MeasurableSet (B k))
    (hf : Integrable f P) (h₀ : ∀ᵐ x ∂P, 0 ≤ f x)
    (hc : ∀ᵐ x ∂P, x ∈ A → ∃ k ∈ S, x ∈ B k) :
    (∫ x in A, f x ∂P) ≤ ∑ k ∈ S, ∫ x in B k, f x ∂P := by
  have hi (k : ι) (_ : k ∈ S) := hf.indicator (hB k)
  simp_rw [← integral_indicator hA, ← integral_indicator (hB _)]
  rw [← integral_finsetSum _ hi]
  refine integral_mono_ae (hf.indicator hA) (integrable_finsetSum _ hi) ?_
  filter_upwards [h₀, hc] with x hx h
  have hn (k : ι) (_ : k ∈ S) : 0 ≤ (B k).indicator f x := by
    by_cases h' : x ∈ B k <;> simp [h', hx]
  by_cases ha : x ∈ A
  · obtain ⟨k, hk, hbk⟩ := h ha
    exact (le_of_eq (by rw [indicator_of_mem ha, indicator_of_mem hbk])).trans
      (Finset.single_le_sum hn hk)
  · rw [indicator_of_notMem ha]
    exact Finset.sum_nonneg hn

variable [Fintype ι] [DecidableEq ι] {N : ι → Finset ι}
    {w g : ι → Ω → ℝ} {Y : Ω → ℝ} {p : ℝ} {U : ι → Set Ω}

theorem prediction_lower (hp : 0 ≤ p) (hU : ∀ i, MeasurableSet (U i))
    (hB : ∀ k, MeasurableSet (B k)) (hw : ∀ i, Integrable (w i) P)
    (h₀ : ∀ i, ∀ᵐ x ∂P, 0 ≤ w i x)
    (hs : ∀ i, (∫ x in U i, w i x ∂P) = ∫ x, w i x ^ 2 ∂P)
    (hc : ∀ i, ∀ᵐ x ∂P, x ∈ U i → ∃ k ∈ N i, x ∈ B k)
    (hi : ∀ i k, Integrable (fun x => Y x * g k x * w i x) P)
    (ht : ∀ i k, k ∈ N i → p * (∫ x in B k, w i x ∂P) ≤ ∫ x, Y x * g k x * w i x ∂P) :
    p * (∑ i, ∫ x, w i x ^ 2 ∂P) ≤
      ∑ k, ∫ x, Y x * (g k x * predictionGroup N w k x) ∂P := by
  calc
    _ ≤ ∑ i, ∑ k ∈ N i, ∫ x, Y x * g k x * w i x ∂P := by
      rw [Finset.mul_sum]
      refine Finset.sum_le_sum fun i _ => ?_
      rw [← hs i]
      have h := mul_le_mul_of_nonneg_left (prediction_cover (hU i) hB (hw i) (h₀ i) (hc i)) hp
      rw [Finset.mul_sum] at h
      exact h.trans (Finset.sum_le_sum (ht i))
    _ = _ := by
      rw [prediction_switch N (fun i k => ∫ x, Y x * g k x * w i x ∂P)]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [← integral_finsetSum _ (fun i _ => hi i k)]
      simp_rw [predictionGroup, ← mul_assoc, Finset.mul_sum]

end FPP3
