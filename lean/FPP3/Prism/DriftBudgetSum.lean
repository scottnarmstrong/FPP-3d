module

public import FPP3.Prism.DriftChargePlane
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging the square-root cost over planes
-/

public section

open Real Finset Set
namespace FPP3

variable {m : ℕ} {u w τ R r s p Z P D E X F η θ I K : ℝ}

theorem sum_sqrt_information {S : Finset ℕ} {ι : ℕ → ℝ}
    (hK : 0 ≤ K) (hI : 0 ≤ I) (hE : 0 ≤ E)
    (hi : ∀ i ∈ S, 0 ≤ ι i) (hs : (∑ i ∈ S, ι i) ≤ (S.card:ℝ)*I) :
    (∑ i ∈ S, √((K+1)*ι i*E)) ≤ (S.card:ℝ)*√((K+1)*I*E) := by
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [mul_pow,sq_sqrt (by positivity)]
  refine le_trans (sq_sum_le_card_mul_sum_sq (s := S) (f := fun i => √((K+1)*ι i*E))) ?_
  have he : (∑ i ∈ S, √((K+1)*ι i*E)^2) = (K+1)*(∑ i ∈ S, ι i)*E := by
    rw [Finset.mul_sum,Finset.sum_mul]
    exact Finset.sum_congr rfl fun i h => sq_sqrt (mul_nonneg (mul_nonneg (by positivity) (hi i h)) hE)
  rw [he]
  refine le_trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hs (by positivity : 0 ≤ K+1)) hE)
    (Nat.cast_nonneg (α := ℝ) S.card)) ?_
  exact le_of_eq (by ring)

theorem driftBudget_sum {S : Finset ℕ} {ι : ℕ → ℝ}
    (hK : 0 ≤ K) (hI : 0 ≤ I) (hE : 0 ≤ E)
    (hi : ∀ i ∈ S, 0 ≤ ι i) (hs : (∑ i ∈ S, ι i) ≤ (S.card:ℝ)*I)
    (hη : 0 < η) (hθ : 0 < θ) :
    (∑ i ∈ S, driftBudget E η θ K (ι i)) ≤
      (S.card:ℝ)*driftBudget E η θ K I := by
  unfold driftBudget
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum]
  refine le_trans (add_le_add (mul_le_mul_of_nonneg_left
    (sum_sqrt_information hK hI hE hi hs) (by norm_num : (0:ℝ) ≤ 512))
    (mul_le_mul_of_nonneg_left hs (by positivity : 0 ≤ 65536/η + 140000/θ))) ?_
  exact le_of_eq (by ring)

end FPP3
