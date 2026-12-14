module

public import FPP3.Prism.PredictionWeight
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
# A bounded soft minimum over a probability space

The integral of the truncated exponential is always between the
positive floor and four. The logarithm is therefore well defined.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {F G : Ω → ℝ} {Q δ e v : ℝ}

noncomputable def freshMean (P : Measure Ω) (Q δ : ℝ) (F : Ω → ℝ) : ℝ :=
  ∫ ω, predictionWeight Q δ (F ω) ∂P

noncomputable def meanPrice (P : Measure Ω) (Q δ : ℝ) (F : Ω → ℝ) : ℝ :=
  -Q * log (freshMean P Q δ F)

theorem weight_integrable (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (Q : ℝ) (hδ : 0 ≤ δ) (hδ' : δ ≤ 1) :
    Integrable (fun ω => predictionWeight Q δ (F ω)) P := by
  have hm := (continuous_predictionWeight Q δ).measurable.comp hF
  refine Integrable.of_bound hm.aestronglyMeasurable 4 (Filter.Eventually.of_forall fun ω => ?_)
  have hh := predictionWeight_bounds hδ hδ' Q (F ω)
  rw [Real.norm_eq_abs, abs_of_nonneg hh.1]
  exact hh.2

theorem freshMean_bounds (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (Q : ℝ) (hδ : 0 ≤ δ) (hδ' : δ ≤ 1) :
    δ ≤ freshMean P Q δ F ∧ freshMean P Q δ F ≤ 4 := by
  have hi := weight_integrable P hF Q hδ hδ'
  have hl := integral_mono (integrable_const δ) hi
    (fun ω => le_add_of_nonneg_left (exp_pos _).le)
  have hu := integral_mono hi (integrable_const (4 : ℝ))
    (fun ω => (predictionWeight_bounds hδ hδ' Q (F ω)).2)
  simpa only [freshMean, integral_const, probReal_univ, one_smul] using And.intro hl hu

theorem meanPrice_bounds (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) :
    -Q * log 4 ≤ meanPrice P Q δ F ∧ meanPrice P Q δ F ≤ -Q * log δ := by
  have hh := freshMean_bounds P hF Q hδ.le hδ'
  exact ⟨mul_le_mul_of_nonpos_left (log_le_log (hδ.trans_le hh.1) hh.2) (neg_nonpos.mpr hQ.le),
    mul_le_mul_of_nonpos_left (log_le_log hδ hh.1) (neg_nonpos.mpr hQ.le)⟩

end FPP3
