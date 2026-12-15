module

public import FPP3.Prism.CorrelationDerivative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Average correlations with arbitrary measurable parameters
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]
    {P : Measure Ω} [IsProbabilityMeasure P] {q F : Ω → (ι → ℝ) → ℝ}
    {L M R t h : ℝ}

noncomputable def correlationMean (P : Measure Ω) (q F : Ω → (ι → ℝ) → ℝ) (t : ℝ) : ℝ :=
  ∫ w, normalCorrelation (q w) (F w) t ∂P

noncomputable def correlationRate (P : Measure Ω) (q F : Ω → (ι → ℝ) → ℝ) (t : ℝ) : ℝ :=
  ∫ w, correlationSlope (q w) (F w) t ∂P

theorem measurable_correlationFamily (hq : Measurable (Function.uncurry q))
    (hf : Measurable (Function.uncurry F)) (t : ℝ) :
    Measurable (fun w => normalCorrelation (q w) (F w) t) := by
  have he : Measurable (fun z : Ω × ((ι → ℝ) × (ι → ℝ)) =>
      q z.1 z.2.1 * F z.1 (mixNormals t (√(1-t^2)) z.2.1 z.2.2)) :=
    (hq.comp (measurable_fst.prodMk measurable_snd.fst)).mul
      (hf.comp (measurable_fst.prodMk (by fun_prop)))
  exact he.stronglyMeasurable.integral_prod_right'.measurable

omit [Fintype ι] in
theorem measurable_sliceFamily (hf : Measurable (Function.uncurry F)) (t : ℝ) :
    Measurable (Function.uncurry (fun z : Ω × (ι → ℝ) => normalSlice t (F z.1) z.2)) := by
  have hh : Measurable (fun z : (Ω × (ι → ℝ)) × (ι → ℝ) =>
      mixNormals (√t) (√(1-t)) z.1.2 z.2) := by unfold mixNormals; fun_prop
  exact hf.comp (measurable_fst.fst.prodMk hh)

theorem measurable_slicePairFamily (hq : Measurable (Function.uncurry q))
    (hf : Measurable (Function.uncurry F)) (t : ℝ) :
    Measurable (fun z : Ω × (ι → ℝ) => sliceFirstPair (q z.1) (F z.1) t z.2) := by
  have he := measurable_parametric_first (measurable_sliceFamily hq t)
  have hh := measurable_parametric_first (measurable_sliceFamily hf t)
  exact Finset.measurable_sum _ fun i _ =>
    ((measurable_pi_apply i).comp he).mul ((measurable_pi_apply i).comp hh)

theorem normalCorrelation_bounded (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R) (w : Ω) (t : ℝ) :
    |normalCorrelation (q w) (F w) t| ≤ M*R := by
  have hm : Measurable (fun z : (ι → ℝ) × (ι → ℝ) =>
      q w z.1 * F w (mixNormals t (√(1-t^2)) z.1 z.2)) :=
    (hq.of_uncurry_left.comp measurable_fst).mul
      (hf.of_uncurry_left.comp (by unfold mixNormals; fun_prop))
  refine integral_abs_bounded hm fun z => ?_
  rw [abs_mul]
  exact mul_le_mul (hb w _) (hr w _) (abs_nonneg _) ((abs_nonneg _).trans (hb w 0))

theorem integrable_correlationFamily (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R) (t : ℝ) :
    Integrable (fun w => normalCorrelation (q w) (F w) t) P :=
  bounded_integrable_real (measurable_correlationFamily hq hf t) (fun w => normalCorrelation_bounded hq hb hf hr w t)

theorem integrable_slicePairFamily (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R) (t : ℝ) :
    Integrable (fun z => sliceFirstPair (q z.1) (F z.1) t z.2) (P.prod (normalVector ι)) :=
  bounded_integrable_real (measurable_slicePairFamily hq hf t)
    (fun z => sliceFirstPair_bound hq.of_uncurry_left (hb z.1) hf.of_uncurry_left (hr z.1) t z.2)

theorem integrable_correlationSlope (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R) (t : ℝ) :
    Integrable (fun w => correlationSlope (q w) (F w) t) P :=
  (integrable_slicePairFamily hq hb hf hr t).integral_prod_left.div_const _

theorem correlationRate_eq (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R) (t : ℝ) :
    correlationRate P q F t =
      (∫ z, sliceFirstPair (q z.1) (F z.1) t z.2 ∂P.prod (normalVector ι))/(1-t) := by
  rw [integral_prod _ (integrable_slicePairFamily hq hb hf hr t),correlationRate,← integral_div]
  rfl

end FPP3
