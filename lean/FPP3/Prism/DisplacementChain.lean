module

public import FPP3.Prism.DisplacementTilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing conditional fluctuation errors on all observation levels
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M t : ℝ}
variable {K α : ℝ}
variable {E : ℝ} {m l : ℕ} {J : ℕ → Set ι}
variable {θ : ℝ}

theorem sum_fifteen_sixteenths (N : ℕ) :
    (∑ l ∈ Finset.range N, ((15/16:ℝ)^l)) ≤ 16 := by
  have he : (∑ l ∈ Finset.range N, ((15/16:ℝ)^l)) =
      16*(1-(15/16:ℝ)^N) := by
    induction N with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ,ih,pow_succ]; ring
  rw [he]
  linarith only [show 0 ≤ (15/16:ℝ)^N by positivity]

theorem displacement_cost_sum (hf : DisplacementProfile E K m S J F)
    (hv : ∀ i ∈ S, v i = 0)
    (hθ : 0 < θ) (N : ℕ) :
    (∑ l ∈ Finset.range N, 2*displacementTilt θ l*(
      projectedVariance J (remainingSchedule m) (forwardDifference F v) l - projectedVariance J (remainingSchedule m) (forwardDifference F v) (l+1))) ≤
      32*θ*displacementCost E K*(∑ i, v i^2) := by
  have he := displacementCost_nonneg E hf.2.1
  have hs : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  let M := 2*θ*displacementCost E K*(∑ i, v i^2)
  have hm : 0 ≤ M := by unfold M; positivity
  have hh (l : ℕ) (_ : l ∈ Finset.range N) :
      2*displacementTilt θ l*(
        projectedVariance J (remainingSchedule m) (forwardDifference F v) l - projectedVariance J (remainingSchedule m) (forwardDifference F v) (l+1)) ≤ M*((15/16:ℝ)^l) := by
    have hu := displacement_variance_decay hf hv l
    have ht := displacementTilt_pos hθ l
    refine le_trans (mul_le_mul_of_nonneg_left ((sub_le_self _
      (normalVariation_nonneg _ _ _)).trans hu) (by positivity)) ?_
    unfold M displacementTilt
    exact le_of_eq (by field_simp)
  refine (Finset.sum_le_sum hh).trans ?_
  rw [← Finset.mul_sum]
  exact (mul_le_mul_of_nonneg_left (sum_fifteen_sixteenths N) hm).trans_eq (by unfold M; ring)

theorem displacement_chain (hJ : ∀ l, J l ⊆ J (l+1)) (hq : UnitLikelihood q)
    (hf : DisplacementProfile E K m S J F)
    (hv : ∀ i ∈ S, v i = 0)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*E)) ≤ 1 / 12) (N : ℕ) :
    |likelihoodGap (normalVector ι) q (forwardDifference F v) - projectedGap J (remainingSchedule m) q (forwardDifference F v) 0| ≤
      √((∫ x, q x ∂normalVector ι) * projectedVariance J (remainingSchedule m) (forwardDifference F v) N) + (∑ l ∈ Finset.range N, projectedEntropy J (remainingSchedule m) q (l+1) / displacementTilt θ l) +
      (32*θ*displacementCost E K*(∑ i, v i^2)) * (∫ x, q x ∂normalVector ι) := by
  have he := hf.1
  have ht := hf.2.2.2.2.2
  have hl := forwardDifference_lip hf.2.2.1 v
  have hu := projectedGap_telescope hJ
    (fun l => ⟨(remainingSchedule_bounds m l).1.le,(remainingSchedule_bounds m l).2⟩)
    (fun l => remainingSchedule_anti m (Nat.le_succ l)) hq (by positivity) hl
    (R := fun l => (4*(E*exposureVariance l)))
    (fun l => by unfold exposureVariance; positivity)
    (fun l => forwardDifference_unobserved (ht l) v)
    (displacementTilt_pos hθ) (displacementTilt_small he hs m) N
  exact hu.trans (add_le_add_right (mul_le_mul_of_nonneg_right
    (displacement_cost_sum hf hv hθ N) (likelihood_integral_bounds hq).1) _)

end FPP3
