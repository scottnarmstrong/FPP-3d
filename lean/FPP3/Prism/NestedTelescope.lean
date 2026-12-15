module

public import FPP3.Prism.NestedLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variance-sensitive entropy bound for nested observations
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι}


open Filter
open scoped Topology

theorem nested_cost_sum (hL : 0 ≤ L) (hf : NestedLip L J F) (hθ : 0 < θ) (N : ℕ) :
    (∑ l ∈ Finset.range N, 2*displacementTilt θ l*(
      projectedVariance J (remainingSchedule 0) F l -
      projectedVariance J (remainingSchedule 0) F (l+1))) ≤ 2*θ*(∑' l, ((15/16:ℝ)^l) * testProfile J F (l+1)) := by
  refine le_trans ?_ (mul_le_mul_of_nonneg_left
    ((testProfile_summable hL hf).sum_le_tsum (Finset.range N)
      (fun l _ => mul_nonneg (by positivity) (testProfile_nonneg _ _ _))) (by positivity))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun l _ => ?_
  have ht := displacementTilt_pos hθ l
  refine (mul_le_mul_of_nonneg_left (sub_le_self _ (normalVariation_nonneg _ _ _))
    (mul_nonneg (by norm_num) ht.le)).trans_eq ?_
  rw [displacementTilt,testProfile]
  field_simp

theorem nested_tilt (hL : 0 ≤ L)
    (hs : (π/2)^2 * (θ^2 * (24*L)) ≤ 1 / 12) (l : ℕ) :
    (π/2)^2 * ((displacementTilt θ l)^2 *
      (2*(L*remainingSchedule 0 l + L*exposureVariance l))) ≤ 1 / 12 := by
  refine le_trans ?_ (displacementTilt_small hL hs 0 l)
  refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left ?_ (by norm_num)) (sq_nonneg _)) (sq_nonneg _)
  have he : 0 < exposureVariance l := by unfold exposureVariance; positivity
  rw [pow_zero]
  linarith only [mul_nonneg hL he.le,mul_nonneg hL (remainingSchedule_bounds 0 l).1.le]

theorem nested_telescope (hJ : ∀ l, J l ⊆ J (l+1)) (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hf : NestedLip L J F)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*L)) ≤ 1 / 12) :
    |likelihoodGap (normalVector ι) q F - projectedGap J (remainingSchedule 0) q F 0| ≤
      (∑' l, ((15/16:ℝ)^l) * projectedEntropy J (remainingSchedule 0) q (l+1)) / θ +
      2*θ*(∑' l, ((15/16:ℝ)^l) * testProfile J F (l+1))*(∫ x, q x ∂normalVector ι) := by
  have hh := (projectedEntropy_summable hq J (remainingSchedule 0)).hasSum.tendsto_sum_nat
  have he : Tendsto (fun N => (∑ l ∈ Finset.range N, projectedEntropy J (remainingSchedule 0) q (l+1) / displacementTilt θ l)) atTop
      (𝓝 ((∑' l, ((15/16:ℝ)^l) * projectedEntropy J (remainingSchedule 0) q (l+1)) / θ)) := by
    have hu := hh.div_const θ
    simpa only [displacementTilt,div_div_eq_mul_div,← Finset.sum_div,mul_comm] using hu
  have ht := ((projected_tail_limit hq (by positivity) (nested_variance_decay hL hf)).add he).add_const
    (2*θ*(∑' l, ((15/16:ℝ)^l) * testProfile J F (l+1))*(∫ x, q x ∂normalVector ι))
  rw [zero_add] at ht
  apply ge_of_tendsto ht
  refine Eventually.of_forall fun N => ?_
  have hu := projectedGap_telescope hJ
    (fun l => ⟨(remainingSchedule_bounds 0 l).1.le,(remainingSchedule_bounds 0 l).2⟩)
    (fun l => remainingSchedule_anti 0 (Nat.le_succ l)) hq hL hf.1
    (fun l => mul_nonneg hL (show 0 ≤ exposureVariance l by unfold exposureVariance; positivity))
    hf.2 (displacementTilt_pos hθ) (nested_tilt hL hs) N
  exact hu.trans (add_le_add_right (mul_le_mul_of_nonneg_right
    (nested_cost_sum hL hf hθ N) (likelihood_integral_bounds hq).1) _)

end FPP3
