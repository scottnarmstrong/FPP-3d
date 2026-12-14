module

public import FPP3.Prism.NormalEndpoints
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite telescoping bound for projected likelihood gaps
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

variable {A B C D : ℕ → ι → ℝ} {r t : ℕ → ℝ}

theorem sum_abs_steps {f : ℕ → ℝ} {x : ℝ} (K : ℕ) :
    |x - f 0| ≤ |x - f K| + ∑ k ∈ Finset.range K, |f (k+1) - f k| := by
  refine (abs_sub_le x (f K) (f 0)).trans (add_le_add_right ?_ _)
  rw [← Finset.sum_range_sub f K]
  exact Finset.abs_sum_le_sum_abs _ _

theorem normalDiscrepancy_telescope (h : ∀ k i, A k i^2 + B k i^2 = 1)
    (h' : ∀ k i, C k i^2 + D k i^2 = 1)
    (he : ∀ k i, A (k+1) i * C k i = A k i)
    (hq : UnitLikelihood q) (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hr : ∀ k, 0 ≤ r k) (ht : ∀ k, 0 < t k)
    (hnew : ∀ k x, EuclideanLipSq (r k)
      (fun y => normalAverage (A (k+1)) (B (k+1)) F (normalMix (C k) (D k) x y)))
    (hs : ∀ k, (π/2)^2 * ((t k)^2 * r k) ≤ 1 / 12) (K : ℕ) :
    |likelihoodGap (normalVector ι) q F - normalDiscrepancy (A 0) (B 0) q F| ≤
      √((∫ x, q x ∂normalVector ι) * normalVariation (A K) (B K) F) +
      (∑ k ∈ Finset.range K, atomInformation (normalVector ι) (normalAverage (A (k+1)) (B (k+1)) q) / t k) +
      (∑ k ∈ Finset.range K, 2*t k*(
        normalVariation (A k) (B k) F - normalVariation (A (k+1)) (B (k+1)) F)) * (∫ x, q x ∂normalVector ι) := by
  have hh (k : ℕ) (_ : k ∈ Finset.range K) :
      |normalDiscrepancy (A (k+1)) (B (k+1)) q F - normalDiscrepancy (A k) (B k) q F| ≤
        atomInformation (normalVector ι) (normalAverage (A (k+1)) (B (k+1)) q) / t k +
        2*t k*(normalVariation (A k) (B k) F - normalVariation (A (k+1)) (B (k+1)) F) * (∫ x, q x ∂normalVector ι) := by
    have hu := normalDiscrepancy_gibbs (h (k+1)) (h' k) (h k) (he k) hq hL hf
      (hr k) (hnew k) (hs k)
    apply (mul_le_mul_iff_right₀ (ht k)).mp
    rw [mul_add,mul_div_cancel₀ _ (ht k).ne']
    linarith only [hu]
  have he' : |likelihoodGap (normalVector ι) q F - normalDiscrepancy (A K) (B K) q F| ≤
      √((∫ x, q x ∂normalVector ι) * normalVariation (A K) (B K) F) := by
    rw [← sqrt_sq_eq_abs]
    exact sqrt_le_sqrt (normalDiscrepancy_tail (h K) hq hL hf)
  refine (sum_abs_steps (f := fun k => normalDiscrepancy (A k) (B k) q F) K).trans ?_
  rw [add_assoc]
  refine add_le_add he' ?_
  rw [Finset.sum_mul,← Finset.sum_add_distrib]
  exact Finset.sum_le_sum hh

end FPP3
