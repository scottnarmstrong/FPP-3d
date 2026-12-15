module

public import FPP3.Prism.CorrelationAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Differentiating averaged Gaussian correlations including arbitrary parameters
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]
    {P : Measure Ω} [IsProbabilityMeasure P] {q F : Ω → (ι → ℝ) → ℝ}
    {L M R t h : ℝ}

theorem correlationMean_hasDerivAt (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R)
    (hL : 0 ≤ L) (hl : ∀ w, EuclideanLipSq L (F w)) (ht : 0 ≤ t) (ht' : t < 1) :
    HasDerivAt (correlationMean P q F) (correlationRate P q F t) t := by
  refine hasDerivAt_of_quadratic_bound (K := correlationCost ι L M t)
    (sub_pos.mpr ht') (fun h hh => ?_)
  exact integral_approximation_uniform
    (integrable_correlationFamily hq hb hf hr (t+h))
    (integrable_correlationFamily hq hb hf hr t)
    (integrable_correlationSlope hq hb hf hr t)
    (fun w => normalCorrelation_error hq.of_uncurry_left (hb w) hL (hl w) (hr w) ht ht' hh)

theorem continuous_normalCorrelation {q F : (ι → ℝ) → ℝ}
    (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Continuous F) (hr : ∀ x, |F x| ≤ R) :
    Continuous (normalCorrelation q F) := by
  unfold normalCorrelation
  refine continuous_of_dominated (fun t =>
    (normalCorrelation_integrable hq hb hf.measurable hr t).aestronglyMeasurable)
    (bound := fun _ => M*R) (fun t => ae_of_all _ fun z => ?_)
    (integrable_const _) (ae_of_all _ fun z => ?_)
  · rw [Real.norm_eq_abs,abs_mul]
    exact mul_le_mul (hb _) (hr _) (abs_nonneg _) ((abs_nonneg _).trans (hb 0))
  exact continuous_const.mul (hf.comp (by unfold mixNormals; fun_prop))

theorem continuous_correlationMean (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R)
    (hL : 0 ≤ L) (hl : ∀ w, EuclideanLipSq L (F w)) :
    Continuous (correlationMean P q F) := by
  unfold correlationMean
  refine continuous_of_dominated (fun t =>
    (integrable_correlationFamily hq hb hf hr t).aestronglyMeasurable)
    (bound := fun _ => M*R) (fun t => ae_of_all _ fun w => ?_)
    (integrable_const _) (ae_of_all _ fun w => ?_)
  · rw [Real.norm_eq_abs]
    exact normalCorrelation_bounded hq hb hf hr w t
  exact continuous_normalCorrelation hq.of_uncurry_left (hb w)
    (euclideanLipSq_lipschitz hL (hl w)).continuous (hr w)

theorem correlationMean_gap (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R) :
    correlationMean P q F 1 - correlationMean P q F 0 =
      ∫ w, likelihoodGap (normalVector ι) (q w) (F w) ∂P := by
  rw [correlationMean,correlationMean,← integral_sub
    (integrable_correlationFamily hq hb hf hr 1) (integrable_correlationFamily hq hb hf hr 0)]
  simp only [normalCorrelation_one,normalCorrelation_zero,likelihoodGap]

end FPP3
