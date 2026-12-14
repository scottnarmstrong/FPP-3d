module

public import FPP3.Prism.DisplacementChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing to the limit over the Gaussian observations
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

open Filter
open scoped Topology

theorem projectedEntropy_bounds (hq : UnitLikelihood q) (J : ℕ → Set ι)
    (ρ : ℕ → ℝ) (l : ℕ) :
    0 ≤ projectedEntropy J ρ q l ∧ projectedEntropy J ρ q l ≤ 1 :=
  ⟨atomInformation_nonneg (normalAverage_unit _ _ hq),
    atomInformation_le_one (normalAverage_unit _ _ hq)⟩

theorem projectedEntropy_summable (hq : UnitLikelihood q) (J : ℕ → Set ι)
    (ρ : ℕ → ℝ) :
    Summable (fun l => ((15/16:ℝ)^l) * projectedEntropy J ρ q (l+1)) := by
  refine Summable.of_nonneg_of_le
    (fun l => mul_nonneg (by positivity) (projectedEntropy_bounds hq J ρ _).1)
    (fun l => mul_le_of_le_one_right (by positivity) (projectedEntropy_bounds hq J ρ _).2)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num))

theorem displacement_tail_limit (hf : DisplacementProfile E K m S J F)
    (hv : ∀ i ∈ S, v i = 0)
    (hq : UnitLikelihood q) :
    Tendsto (fun N => √((∫ x, q x ∂normalVector ι) * projectedVariance J (remainingSchedule m) (forwardDifference F v) N)) atTop (𝓝 0) := by
  have he := displacementCost_nonneg E hf.2.1
  have hv' : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hm := (likelihood_integral_bounds (P := normalVector ι) hq).1
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one
    (show (0:ℝ) ≤ 15/16 by norm_num) (by norm_num)
  have hu : Tendsto (fun N : ℕ => √((∫ x, q x ∂normalVector ι) * displacementCost E K*(∑ i, v i^2)) * (15/16:ℝ)^N) atTop (𝓝 0) :=
    by simpa only [mul_zero] using ht.const_mul (√((∫ x, q x ∂normalVector ι) * displacementCost E K*(∑ i, v i^2)))
  refine squeeze_zero (fun _ => sqrt_nonneg _) (fun N => ?_) hu
  refine (sqrt_le_sqrt (mul_le_mul_of_nonneg_left (displacement_variance_decay hf hv N) hm)).trans_eq ?_
  rw [← mul_assoc,← mul_assoc,sqrt_mul (by positivity),sqrt_sq (by positivity)]

theorem displacement_limit (hJ : ∀ l, J l ⊆ J (l+1)) (hq : UnitLikelihood q)
    (hf : DisplacementProfile E K m S J F)
    (hv : ∀ i ∈ S, v i = 0)
    (hθ : 0 < θ) (hs : (π/2)^2 * (θ^2 * (24*E)) ≤ 1 / 12) :
    |likelihoodGap (normalVector ι) q (forwardDifference F v) - projectedGap J (remainingSchedule m) q (forwardDifference F v) 0| ≤
      (∑' l, ((15/16:ℝ)^l) * projectedEntropy J (remainingSchedule m) q (l+1)) / θ + (32*θ*displacementCost E K*(∑ i, v i^2)) * (∫ x, q x ∂normalVector ι) := by
  have hh := (projectedEntropy_summable hq J (remainingSchedule m)).hasSum.tendsto_sum_nat
  have he : Tendsto (fun N => (∑ l ∈ Finset.range N, projectedEntropy J (remainingSchedule m) q (l+1) / displacementTilt θ l)) atTop (𝓝 ((∑' l, ((15/16:ℝ)^l) * projectedEntropy J (remainingSchedule m) q (l+1)) / θ)) := by
    have hu := hh.div_const θ
    simpa only [displacementTilt,div_div_eq_mul_div,← Finset.sum_div,mul_comm] using hu
  have ht := ((displacement_tail_limit hf hv hq).add he).add_const
    ((32*θ*displacementCost E K*(∑ i, v i^2)) * (∫ x, q x ∂normalVector ι))
  rw [zero_add] at ht
  exact ge_of_tendsto ht (Eventually.of_forall (displacement_chain hJ hq hf hv hθ hs))

end FPP3
