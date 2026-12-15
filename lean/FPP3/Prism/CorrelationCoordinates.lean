module

public import FPP3.Prism.CorrelationMeanDerivative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Coordinates of the averaged correlation derivative
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]
    {P : Measure Ω} [IsProbabilityMeasure P] {q F : Ω → (ι → ℝ) → ℝ}
    {L M R t h : ℝ}

theorem measurable_correlationCoordinate (hq : Measurable (Function.uncurry q))
    (hf : Measurable (Function.uncurry F)) (t : ℝ) (i : ι) :
    Measurable (fun z : Ω × (ι → ℝ) => normalFirst (normalSlice t (q z.1) z.2) i * normalFirst (normalSlice t (F z.1) z.2) i) :=
  ((measurable_pi_apply i).comp (measurable_parametric_first (measurable_sliceFamily hq t))).mul
    ((measurable_pi_apply i).comp (measurable_parametric_first (measurable_sliceFamily hf t)))

theorem integrable_correlationCoordinate (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R) (t : ℝ) (i : ι) :
    Integrable (fun z => normalFirst (normalSlice t (q z.1) z.2) i * normalFirst (normalSlice t (F z.1) z.2) i) (P.prod (normalVector ι)) := by
  refine bounded_integrable_real (measurable_correlationCoordinate hq hf t i)
    (M := (M*normalLength ι)*(R*normalLength ι)) (fun z => ?_)
  have he := (measurable_sliceFamily hq t).of_uncurry_left (x := z)
  have hh := (measurable_sliceFamily hf t).of_uncurry_left (x := z)
  have hi := normalFirst_bounded_length he (fun _ => hb z.1 _) i
  rw [abs_mul]
  exact mul_le_mul hi (normalFirst_bounded_length hh (fun _ => hr z.1 _) i)
    (abs_nonneg _) ((abs_nonneg _).trans hi)

theorem correlationRate_coordinates (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R) (t : ℝ) :
    correlationRate P q F t =
      (∑ i, ∫ z, normalFirst (normalSlice t (q z.1) z.2) i * normalFirst (normalSlice t (F z.1) z.2) i ∂P.prod (normalVector ι))/(1-t) := by
  rw [correlationRate_eq hq hb hf hr]
  unfold sliceFirstPair
  rw [integral_finsetSum _ (fun i _ => integrable_correlationCoordinate hq hb hf hr t i)]

end FPP3
