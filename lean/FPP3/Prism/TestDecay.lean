module

public import FPP3.Prism.DisplacementGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A discrepancy estimate using projected variances on all scales
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι} {ρ R' : ℕ → ℝ}

open Filter
open scoped Topology

theorem projected_cost_sum (hθ : 0 < θ) (hv : 0 ≤ E)
    (hv' : ∀ l, projectedVariance J ρ F l ≤ E*((15/16:ℝ)^l)^2) (N : ℕ) :
    (∑ l ∈ Finset.range N, 2*displacementTilt θ l*(
      projectedVariance J ρ F l - projectedVariance J ρ F (l+1))) ≤ 32*θ*E := by
  have hh (l : ℕ) (_ : l ∈ Finset.range N) :
      2*displacementTilt θ l*(
        projectedVariance J ρ F l - projectedVariance J ρ F (l+1)) ≤ 2*θ*E*((15/16:ℝ)^l) := by
    have ht := displacementTilt_pos hθ l
    refine le_trans (mul_le_mul_of_nonneg_left ((sub_le_self _
      (normalVariation_nonneg _ _ _)).trans (hv' l)) (by positivity)) ?_
    unfold displacementTilt
    exact le_of_eq (by field_simp)
  refine (Finset.sum_le_sum hh).trans ?_
  rw [← Finset.mul_sum]
  exact (mul_le_mul_of_nonneg_left (sum_fifteen_sixteenths N) (by positivity)).trans_eq (by ring)

theorem projected_decay_finite (hJ : ∀ l, J l ⊆ J (l+1)) (hρ : ∀ l, 0 ≤ ρ l ∧ ρ l < 1)
    (hm : ∀ l, ρ (l+1) ≤ ρ l) (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hr : ∀ l, 0 ≤ R' l) (hu : ∀ l, UnobservedLipSq (R' l) (J l) F)
    (hθ : 0 < θ) (hs : ∀ l, (π/2)^2 * ((displacementTilt θ l)^2 * (2*(L*ρ l + R' l))) ≤ 1 / 12)
    (hv : 0 ≤ E) (hv' : ∀ l, projectedVariance J ρ F l ≤ E*((15/16:ℝ)^l)^2)
    (N : ℕ) :
    |likelihoodGap (normalVector ι) q F - projectedGap J ρ q F 0| ≤
      √((∫ x, q x ∂normalVector ι) * projectedVariance J ρ F N) + (∑ l ∈ Finset.range N, projectedEntropy J ρ q (l+1) / displacementTilt θ l) +
      (32*θ*E)*(∫ x, q x ∂normalVector ι) := by
  have hh := projectedGap_telescope hJ hρ hm hq hL hf hr hu (displacementTilt_pos hθ) hs N
  exact hh.trans (add_le_add_right (mul_le_mul_of_nonneg_right
    (projected_cost_sum hθ hv hv' N) (likelihood_integral_bounds hq).1) _)

theorem projected_tail_limit (hq : UnitLikelihood q) (hv : 0 ≤ E)
    (hv' : ∀ l, projectedVariance J ρ F l ≤ E*((15/16:ℝ)^l)^2) :
    Tendsto (fun N => √((∫ x, q x ∂normalVector ι) * projectedVariance J ρ F N)) atTop (𝓝 0) := by
  have hm := (likelihood_integral_bounds (P := normalVector ι) hq).1
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one
    (show (0:ℝ) ≤ 15/16 by norm_num) (by norm_num)
  have hu : Tendsto (fun N : ℕ => √((∫ x, q x ∂normalVector ι) * E) * (15/16:ℝ)^N) atTop (𝓝 0) :=
    by simpa only [mul_zero] using ht.const_mul (√((∫ x, q x ∂normalVector ι) * E))
  refine squeeze_zero (fun _ => sqrt_nonneg _) (fun N => ?_) hu
  refine (sqrt_le_sqrt (mul_le_mul_of_nonneg_left (hv' N) hm)).trans_eq ?_
  rw [← mul_assoc,sqrt_mul (by positivity),sqrt_sq (by positivity)]

theorem projected_decay_limit (hJ : ∀ l, J l ⊆ J (l+1)) (hρ : ∀ l, 0 ≤ ρ l ∧ ρ l < 1)
    (hm : ∀ l, ρ (l+1) ≤ ρ l) (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hr : ∀ l, 0 ≤ R' l) (hu : ∀ l, UnobservedLipSq (R' l) (J l) F)
    (hθ : 0 < θ) (hs : ∀ l, (π/2)^2 * ((displacementTilt θ l)^2 * (2*(L*ρ l + R' l))) ≤ 1 / 12)
    (hv : 0 ≤ E) (hv' : ∀ l, projectedVariance J ρ F l ≤ E*((15/16:ℝ)^l)^2) :
    |likelihoodGap (normalVector ι) q F - projectedGap J ρ q F 0| ≤
      (∑' l, ((15/16:ℝ)^l) * projectedEntropy J ρ q (l+1)) / θ + (32*θ*E)*(∫ x, q x ∂normalVector ι) := by
  have hh := (projectedEntropy_summable hq J ρ).hasSum.tendsto_sum_nat
  have he : Tendsto (fun N => (∑ l ∈ Finset.range N, projectedEntropy J ρ q (l+1) / displacementTilt θ l)) atTop (𝓝 ((∑' l, ((15/16:ℝ)^l) * projectedEntropy J ρ q (l+1)) / θ)) := by
    have hu := hh.div_const θ
    simpa only [displacementTilt,div_div_eq_mul_div,← Finset.sum_div,mul_comm] using hu
  have ht := ((projected_tail_limit hq hv hv').add he).add_const
    ((32*θ*E)*(∫ x, q x ∂normalVector ι))
  rw [zero_add] at ht
  exact ge_of_tendsto ht (Eventually.of_forall (projected_decay_finite hJ hρ hm hq hL hf hr hu hθ hs hv hv'))

theorem projected_decay_gap (hJ : ∀ l, J l ⊆ J (l+1)) (hρ : ∀ l, 0 ≤ ρ l ∧ ρ l < 1)
    (hm : ∀ l, ρ (l+1) ≤ ρ l) (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hr : ∀ l, 0 ≤ R' l) (hu : ∀ l, UnobservedLipSq (R' l) (J l) F)
    (hθ : 0 < θ) (hs : ∀ l, (π/2)^2 * ((displacementTilt θ l)^2 * (2*(L*ρ l + R' l))) ≤ 1 / 12)
    (hv : 0 ≤ E) (hv' : ∀ l, projectedVariance J ρ F l ≤ E*((15/16:ℝ)^l)^2)
    (hb : ∀ x, |F x| ≤ M) (hb' : θ*M ≤ 1) :
    |likelihoodGap (normalVector ι) q F| ≤
      weightedExposure (projectedEntropy J ρ q) / θ +
      θ*((∫ x, F x^2 ∂normalVector ι)+32*E)*(∫ x, q x ∂normalVector ι) := by
  have hh := projected_decay_limit hJ hρ hm hq hL hf hr hu hθ hs hv hv'
  have hi := normalDiscrepancy_start (projection_unit (J 0) (hρ 0).1 (hρ 0).2.le)
    hq hL hf hb (show |θ| * M ≤ 1 by rwa [abs_of_pos hθ])
  have he : |projectedGap J ρ q F 0| ≤ projectedEntropy J ρ q 0 / θ +
      θ*(∫ x, F x^2 ∂normalVector ι)*(∫ x, q x ∂normalVector ι) := by
    apply (mul_le_mul_iff_right₀ hθ).mp
    rw [mul_add,mul_div_cancel₀ _ hθ.ne',projectedGap,projectedEntropy]
    linarith only [hi]
  have hu := abs_sub_le (likelihoodGap (normalVector ι) q F) (projectedGap J ρ q F 0) 0
  rw [sub_zero,sub_zero] at hu
  unfold weightedExposure
  rw [add_div]
  linarith only [hh,he,hu]

end FPP3
