module

public import FPP3.Prism.TailWeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Translating the two parts of the weight

Above the saturation threshold a small shift acts by the exact
exponential multiplier. The exceptional part retains the lower
bound from the Lipschitz estimate.
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {F G : Ω → ℝ} {Q δ e v : ℝ}

theorem weight_translation (hQ : 0 < Q) (hδ : 0 ≤ δ) (hv : |v| ≤ Q / 4) (x : ℝ) :
    exp (-(v / Q)) * (predictionWeight Q δ x - tailWeight Q δ x) +
      exp (-(|v| / Q)) * tailWeight Q δ x ≤ predictionWeight Q δ (x + v) := by
  by_cases hx : x < -Q / 4
  · rw [tailWeight,ite_eq_left hx,sub_self,mul_zero,zero_add]
    refine le_trans ?_ (predictionWeight_step hQ hδ x (x+v))
    have hh : max 0 (x + v - x) ≤ |v| := by
      rw [add_sub_cancel_left]
      exact max_le (abs_nonneg _) (le_abs_self _)
    exact mul_le_mul_of_nonneg_right
      (exp_le_exp.mpr (neg_le_neg (div_le_div_of_nonneg_right hh hQ.le)))
      (hδ.trans (le_add_of_nonneg_left (exp_pos _).le))
  have hl := (abs_le.mp hv).1
  have he : exp (-(v/Q)) * cutWeight Q x = cutWeight Q (x+v) := by
    rw [cutWeight_of_linear hQ (by linarith : -Q / 2 ≤ x),
      cutWeight_of_linear hQ (by linarith : -Q / 2 ≤ x+v), ← exp_add]
    congr 1
    ring
  have hh : exp (-(|v|/Q)) ≤ 1 :=
    exp_le_one_iff.mpr (neg_nonpos.mpr (div_nonneg (abs_nonneg _) hQ.le))
  rw [tailWeight,ite_eq_right hx,predictionWeight,add_sub_cancel_right,he,predictionWeight]
  exact add_le_add le_rfl (mul_le_of_le_one_left hδ hh)

theorem freshMean_translation (P : Measure Ω) [IsProbabilityMeasure P] (hF : Measurable F)
    (hQ : 0 < Q) (hδ : 0 ≤ δ) (hδ' : δ ≤ 1) (hv : |v| ≤ Q / 4) :
    exp (-(v / Q)) * (freshMean P Q δ F - tailMean P Q δ F) +
      exp (-(|v| / Q)) * tailMean P Q δ F ≤ freshMean P Q δ (fun ω => F ω + v) := by
  have hi := weight_integrable P hF Q hδ hδ'
  have hj := tailWeight_integrable P hF Q hδ hδ'
  have hk : Integrable (fun ω => predictionWeight Q δ (F ω) - tailWeight Q δ (F ω)) P :=
    hi.sub hj
  unfold freshMean tailMean
  rw [← integral_sub hi hj, ← integral_const_mul, ← integral_const_mul,
    ← integral_add (hk.const_mul _) (hj.const_mul _)]
  exact integral_mono ((hk.const_mul _).add (hj.const_mul _))
    (weight_integrable P (hF.add_const v) Q hδ hδ') fun ω => weight_translation hQ hδ hv (F ω)

end FPP3
