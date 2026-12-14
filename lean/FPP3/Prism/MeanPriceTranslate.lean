module

public import FPP3.Prism.TailTranslation
public import FPP3.Prism.MeanPriceOrder
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Translation of the logarithmic prediction

Convexity of the exponential averages the two shift factors with
the actual fraction of exceptional weight. This avoids introducing
an extra event by Markov's inequality.
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {F G : Ω → ℝ} {Q δ e v : ℝ}

theorem mixed_translation {A B : ℝ} (hA : 0 < A) (hB : 0 ≤ B) (h : B ≤ A)
    (hQ : 0 < Q) (v : ℝ) :
    exp (-((v + 2 * (B / A) * |v|) / Q)) * A ≤
      exp (-(v / Q)) * (A - B) + exp (-(|v| / Q)) * B := by
  let a := B / A
  have ha : 0 ≤ a := div_nonneg hB hA.le
  have hb : 0 ≤ 1 - a := sub_nonneg.mpr (div_le_one_of_le₀ h hA.le)
  have he := convexOn_exp.2 (mem_univ (-(v / Q))) (mem_univ (-(|v| / Q))) hb ha
    (sub_add_cancel _ _)
  simp only [smul_eq_mul] at he
  have hi : -((v + 2 * a * |v|) / Q) ≤ (1-a) * (-(v/Q)) + a * (-(|v|/Q)) := by
    have hl := mul_nonneg ha (show 0 ≤ v + |v| by linarith only [neg_le_abs v])
    field_simp
    linarith only [hl]
  refine (mul_le_mul_of_nonneg_right ((exp_le_exp.mpr hi).trans he) hA.le).trans_eq ?_
  unfold a
  field_simp

theorem meanPrice_translate (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hv : |v| ≤ Q / 4) :
    meanPrice P Q δ (fun ω => F ω + v) ≤
      meanPrice P Q δ F + (v + 2 * tailFraction P Q δ F * |v|) := by
  have hh := hδ.trans_le (freshMean_bounds P hF Q hδ.le hδ').1
  refine meanPrice_exp_compare hQ hδ hδ' hF (hF.add_const v) ?_
  exact (mixed_translation hh (tailMean_nonneg P F Q hδ.le)
    (tailMean_le_freshMean P hF Q hδ.le hδ') hQ v).trans
      (freshMean_translation P hF hQ hδ.le hδ' hv)

theorem meanPrice_contact (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hF : Measurable F) (hG : Measurable G) (he : 0 ≤ e) (hv : |v| ≤ Q / 4)
    {A : Set Ω} (hA : MeasurableSet A) (h : ∀ ω ∉ A, G ω ≤ F ω + v + e) :
    meanPrice P Q δ G ≤ meanPrice P Q δ F + (v + 2 * tailFraction P Q δ F * |v|) + e +
      Q * (4 * P.real A / δ) :=
  (meanPrice_compare_event hQ hδ hδ' (hF.add_const v) hG he hA h).trans
    (add_le_add (add_le_add (meanPrice_translate P hF hQ hδ hδ' hv) le_rfl) le_rfl)

end FPP3
