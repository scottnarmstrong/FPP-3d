module

public import FPP3.Prism.RegionalMarkAux
public import FPP3.Prism.WeightedMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Blockwise Jensen for weighted means
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter

namespace FPP3

variable {Ω ι β : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {D : Ω → β} {d : β} {E : Set Ω}
  {F : Ω → ι → ℝ} {M R : ℝ} {J : Finset ι}

theorem weightedMean_block {q : Ω → ℝ} (P : Measure Ω) [IsProbabilityMeasure P]
    (hq : UnitLikelihood q) (hf : Measurable F) (hR : 0 ≤ R) (hb : ∀ x, (∑ i ∈ J, F x i^2) ≤ R) :
    (∑ i ∈ J, (weightedMean P q (fun x => F x i))^2) ≤ R := by
  rcases (likelihood_integral_bounds (P := P) hq).1.eq_or_lt with h|h
  · simpa only [weightedMean,← h,div_zero,zero_pow (show 2 ≠ 0 by decide),
      Finset.sum_const_zero] using hR
  apply (mul_le_mul_iff_right₀ h).mp
  have hh (i : ι) : Measurable (fun x => F x i) := (measurable_pi_apply i).comp hf
  have hi (i : ι) (hi : i ∈ J) : Integrable (fun x => q x * F x i ^ 2) P := by
    refine likelihood_mul_integrable hq (Integrable.of_bound ((hh i).pow_const _).aestronglyMeasurable R
      (ae_of_all _ fun x => ?_))
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
    exact (Finset.single_le_sum (f := fun i => F x i^2)
      (fun _ _ => sq_nonneg _) hi).trans (hb x)
  rw [Finset.mul_sum]
  refine (Finset.sum_le_sum (s := J) fun i h' => weighted_square_le hq (hh i) (hi i h')
    (weightedMean_mul P hq (fun x => F x i)).symm).trans ?_
  rw [← integral_finsetSum _ hi,← integral_mul_const]
  refine integral_mono (integrable_finsetSum _ hi) ((likelihood_integrable hq).mul_const _) ?_
  intro x
  dsimp only
  rw [← Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left (hb x) (hq.2 x).1

end FPP3
