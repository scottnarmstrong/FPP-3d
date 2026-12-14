module

public import FPP3.Prism.FreshMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Comparing prices under a uniform shift outside an exceptional event

The error from the event is charged to its probability times the
range of the weight divided by the positive floor.
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {F G : Ω → ℝ} {Q δ e v : ℝ}

theorem log_cost_comparison {A B r : ℝ} (hQ : 0 < Q) (hA : 0 < A) (hB : 0 < B)
    (hδ : 0 < δ) (hf : δ ≤ B) (hr : 0 ≤ r) (h : exp (-(e / Q)) * A ≤ B + r) :
    -Q * log B ≤ -Q * log A + e + Q * (r / δ) := by
  have ht := log_le_log (mul_pos (exp_pos _) hA) h
  rw [log_mul (exp_pos _).ne' hA.ne', log_exp] at ht
  have he : B + r = B * (1 + r / B) := by rw [mul_add,mul_one,mul_div_cancel₀ _ hB.ne']
  have hp : 0 < 1 + r / B := by positivity
  rw [he, log_mul hB.ne' hp.ne'] at ht
  have hj : log (1 + r / B) ≤ r / δ :=
    (log_le_sub_one_of_pos hp).trans (by
      rw [add_sub_cancel_left]
      exact div_le_div_of_nonneg_left hr hδ hf)
  have hh := mul_le_mul_of_nonneg_left
    (ht.trans (add_le_add le_rfl hj)) hQ.le
  rw [mul_add Q (- (e / Q)), mul_neg, mul_div_cancel₀ _ hQ.ne'] at hh
  linarith only [hh]

theorem meanPrice_exp_compare (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hF : Measurable F) (hG : Measurable G)
    (h : exp (-(e / Q)) * freshMean P Q δ F ≤ freshMean P Q δ G) :
    meanPrice P Q δ G ≤ meanPrice P Q δ F + e := by
  have hf := (freshMean_bounds P hF Q hδ.le hδ').1
  have hg := (freshMean_bounds P hG Q hδ.le hδ').1
  have hh := log_cost_comparison (r := 0) hQ (hδ.trans_le hf) (hδ.trans_le hg)
    hδ hg le_rfl (h.trans_eq (add_zero _).symm)
  simpa only [zero_div,mul_zero,add_zero,meanPrice] using hh

theorem meanPrice_compare_event (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hF : Measurable F) (hG : Measurable G) (he : 0 ≤ e)
    {A : Set Ω} (hA : MeasurableSet A) (h : ∀ ω ∉ A, G ω ≤ F ω + e) :
    meanPrice P Q δ G ≤ meanPrice P Q δ F + e + Q * (4 * P.real A / δ) := by
  have hf := (freshMean_bounds P hF Q hδ.le hδ').1
  have hg := (freshMean_bounds P hG Q hδ.le hδ').1
  refine log_cost_comparison hQ (hδ.trans_le hf) (hδ.trans_le hg) hδ hg (by positivity) ?_
  have hh : 4 * P.real A = ∫ ω, A.indicator (fun _ => (4 : ℝ)) ω ∂P := by
    rw [integral_indicator hA, setIntegral_const, smul_eq_mul, mul_comm]
  rw [hh, freshMean, freshMean, ← integral_const_mul, ← integral_add
    (weight_integrable P hG Q hδ.le hδ') ((integrable_const _).indicator hA)]
  refine integral_mono ((weight_integrable P hF Q hδ.le hδ').const_mul _)
    ((weight_integrable P hG Q hδ.le hδ').add ((integrable_const _).indicator hA)) fun ω => ?_
  by_cases hw : ω ∈ A
  · rw [indicator_of_mem hw]
    have hi := predictionWeight_bounds hδ.le hδ' Q (F ω)
    have hu : exp (-(e / Q)) ≤ 1 := exp_le_one_iff.mpr (neg_nonpos.mpr (div_nonneg he hQ.le))
    exact ((mul_le_of_le_one_left hi.1 hu).trans hi.2).trans
      (le_add_of_nonneg_left (predictionWeight_bounds hδ.le hδ' _ _).1)
  rw [indicator_of_notMem hw, add_zero]
  have hx : max 0 (G ω - F ω) ≤ e := max_le he (by linarith only [h ω hw])
  refine le_trans ?_ (predictionWeight_step hQ hδ.le (F ω) (G ω))
  exact mul_le_mul_of_nonneg_right
    (exp_le_exp.mpr (neg_le_neg (div_le_div_of_nonneg_right hx hQ.le)))
    (predictionWeight_bounds hδ.le hδ' _ _).1

theorem meanPrice_compare (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hF : Measurable F) (hG : Measurable G) (he : 0 ≤ e) (h : ∀ ω, G ω ≤ F ω + e) :
    meanPrice P Q δ G ≤ meanPrice P Q δ F + e := by
  simpa only [measureReal_empty,mul_zero,zero_div,add_zero] using
    meanPrice_compare_event (P := P) hQ hδ hδ' hF hG he MeasurableSet.empty (fun ω _ => h ω)

end FPP3
