module

public import FPP3.Prism.NormalCorrelation
public import FPP3.Prism.NormalAverageLip
public import FPP3.Prism.HeatMeasurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging a bounded Gaussian test over independent auxiliary data
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {H : Ω → (ι → ℝ) → ℝ} {M : ℝ}


omit [Fintype ι] in
theorem measurable_auxiliary_mean (P : Measure Ω) [IsProbabilityMeasure P]
    (hm : Measurable (Function.uncurry H)) :
    Measurable (fun x => ∫ w, H w x ∂P) :=
  (hm.comp measurable_swap).stronglyMeasurable.integral_prod_right'.measurable

theorem auxiliary_mean_bound {F : Ω → ℝ} (P : Measure Ω) [IsProbabilityMeasure P]
    (hm : Measurable F) (hb : ∀ w, |F w| ≤ M) :
    |∫ w, F w ∂P| ≤ M := by
  have hh := integral_mono (bounded_integrable_real (P := P) hm hb).abs
    (integrable_const _) hb
  simpa only [integral_const,probReal_univ,one_smul] using abs_integral_le_integral_abs.trans hh

theorem averaged_normalAverage (P : Measure Ω) [IsProbabilityMeasure P] (hm : Measurable (Function.uncurry H))
    (hb : ∀ w x, |H w x| ≤ M)
    (a b x : ι → ℝ) :
    normalAverage a b (fun x => ∫ w, H w x ∂P) x = ∫ w, normalAverage a b (H w) x ∂P := by
  let F := fun z : Ω × (ι → ℝ) => H z.1 (normalMix a b x z.2)
  have he : Measurable F := hm.comp (measurable_fst.prodMk
    ((measurable_normalMix a b).comp (measurable_const.prodMk measurable_snd)))
  exact (integral_integral_swap (f := Function.curry F)
    (bounded_integrable_real (P := P.prod (normalVector ι)) he (fun z => hb _ _))).symm

theorem averaged_normalResidual (P : Measure Ω) [IsProbabilityMeasure P] (hm : Measurable (Function.uncurry H))
    (hb : ∀ w x, |H w x| ≤ M)
    (a b : ι → ℝ) (z : (ι → ℝ) × (ι → ℝ)) :
    normalResidual a b (fun x => ∫ w, H w x ∂P) z = ∫ w, normalResidual a b (H w) z ∂P := by
  have ha (x) : Measurable (fun w => H w x) := hm.comp (measurable_id.prodMk measurable_const)
  have hc (w) : Measurable (H w) := hm.comp (measurable_const.prodMk measurable_id)
  have ht : Measurable (fun w => normalAverage a b (H w) z.1) :=
    (measurable_normalAverage_family hm a b).comp (measurable_id.prodMk measurable_const)
  unfold normalResidual
  rw [averaged_normalAverage P hm hb, integral_sub
    (bounded_integrable_real (ha _) (fun _ => hb _ _))
    (bounded_integrable_real ht (fun w => normalAverage_abs_le _ _ (hc w) (hb w) _))]

end FPP3
