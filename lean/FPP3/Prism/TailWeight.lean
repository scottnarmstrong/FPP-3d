module

public import FPP3.Prism.FreshMean
public import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.Linarith

/-!
# The exceptional fraction of the fresh integral

Keep the entire floor and the entire weight below the saturation
threshold. Their fraction of the mean is always between zero and one.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {F G : Ω → ℝ} {Q δ e v : ℝ}

noncomputable def tailWeight (Q δ x : ℝ) : ℝ :=
  if x < -Q / 4 then predictionWeight Q δ x else δ

noncomputable def tailMean (P : Measure Ω) (Q δ : ℝ) (F : Ω → ℝ) : ℝ :=
  ∫ ω, tailWeight Q δ (F ω) ∂P

noncomputable def tailFraction (P : Measure Ω) (Q δ : ℝ) (F : Ω → ℝ) : ℝ :=
  tailMean P Q δ F / freshMean P Q δ F

theorem measurable_tailWeight (Q δ : ℝ) : Measurable (tailWeight Q δ) :=
  Measurable.ite (measurableSet_lt measurable_id measurable_const)
    (continuous_predictionWeight Q δ).measurable measurable_const

theorem tailWeight_bounds (Q : ℝ) (hδ : 0 ≤ δ) (x : ℝ) :
    0 ≤ tailWeight Q δ x ∧ tailWeight Q δ x ≤ predictionWeight Q δ x := by
  have hh : δ ≤ predictionWeight Q δ x := le_add_of_nonneg_left (exp_pos _).le
  unfold tailWeight
  split
  · exact ⟨hδ.trans hh, le_rfl⟩
  exact ⟨hδ,hh⟩

theorem tailWeight_integrable (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (Q : ℝ) (hδ : 0 ≤ δ) (hδ' : δ ≤ 1) :
    Integrable (fun ω => tailWeight Q δ (F ω)) P := by
  have hm := (measurable_tailWeight Q δ).comp hF
  refine Integrable.of_bound hm.aestronglyMeasurable 4 (Filter.Eventually.of_forall fun ω => ?_)
  have hh := tailWeight_bounds Q hδ (F ω)
  rw [Real.norm_eq_abs, abs_of_nonneg hh.1]
  exact hh.2.trans (predictionWeight_bounds hδ hδ' _ _).2

theorem tailMean_nonneg (P : Measure Ω) (F : Ω → ℝ) (Q : ℝ) (hδ : 0 ≤ δ) :
    0 ≤ tailMean P Q δ F :=
  integral_nonneg fun ω => (tailWeight_bounds Q hδ (F ω)).1

theorem tailMean_le_freshMean (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (Q : ℝ) (hδ : 0 ≤ δ) (hδ' : δ ≤ 1) : tailMean P Q δ F ≤ freshMean P Q δ F :=
  integral_mono (tailWeight_integrable P hF Q hδ hδ') (weight_integrable P hF Q hδ hδ')
    fun ω => (tailWeight_bounds Q hδ (F ω)).2

theorem tailFraction_bounds (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1) :
    0 ≤ tailFraction P Q δ F ∧ tailFraction P Q δ F ≤ 1 := by
  have hp := hδ.trans_le (freshMean_bounds P hF Q hδ.le hδ').1
  exact ⟨div_nonneg (tailMean_nonneg P F Q hδ.le) hp.le,
    div_le_one_of_le₀ (tailMean_le_freshMean P hF Q hδ.le hδ') hp.le⟩

theorem tailMean_le (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (Q : ℝ) (hδ : 0 ≤ δ) (hδ' : δ ≤ 1) :
    tailMean P Q δ F ≤ δ + 4 * P.real {ω | F ω < -Q / 4} := by
  let S := {ω | F ω < -Q / 4}
  have hs : MeasurableSet S := measurableSet_lt hF measurable_const
  have he : δ + 4 * P.real S =
      ∫ ω, δ + S.indicator (fun _ => (4 : ℝ)) ω ∂P := by
    rw [integral_add (integrable_const _) ((integrable_const _).indicator hs),
      integral_indicator hs, setIntegral_const, smul_eq_mul, integral_const, probReal_univ,
      one_smul, mul_comm 4]
  rw [show {ω | F ω < -Q / 4} = S from rfl, he]
  refine integral_mono (tailWeight_integrable P hF Q hδ hδ')
    ((integrable_const _).add ((integrable_const _).indicator hs)) fun ω => ?_
  by_cases hh : ω ∈ S
  · rw [indicator_of_mem hh]
    exact ((tailWeight_bounds Q hδ _).2.trans (predictionWeight_bounds hδ hδ' _ _).2).trans
      (le_add_of_nonneg_left hδ)
  rw [indicator_of_notMem hh, add_zero,tailWeight,ite_eq_right (show ¬ F ω < -Q / 4 from hh)]

end FPP3
