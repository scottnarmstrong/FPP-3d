module

public import FPP3.Prism.TripDenominator
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A budget for the exceptional fraction of prediction weight

The denominator loss is a factor of B to the power 960. The denominator
bound and all three contributions to saturation can therefore be used
without taking a further exceptional set.
-/

public section

open MeasureTheory ProbabilityTheory Set Real Finset

namespace FPP3

variable {B Q v δ g h : ℝ}

theorem saturation_variance_error (hB : 100 ≤ B) (hQ : B ^ 1100 ≤ Q) (hv : v ≤ B ^ 2) :
    2 * (v / (Q / 10) ^ 2) ≤ 1 / B ^ 1100 := by
  have hB' : 1 ≤ B := by linarith
  have hp := zero_lt_one.trans_le hB'
  have hq : 0 < Q := (pow_pos hp _).trans_le hQ
  rw [← mul_div_assoc]
  refine (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hv (by norm_num))
    (sq_nonneg _)).trans ?_
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul, div_pow]
  rw [le_div_iff₀ (by norm_num)]
  refine le_trans ?_ (pow_le_pow_left₀ (pow_pos hp _).le hQ 2)
  have hh : 200 ≤ B ^ 1098 := by
    refine le_trans (b := B ^ 2) (by nlinarith only [hB]) (pow_le_pow_right₀ hB' (by decide))
  rw [← pow_mul]
  calc
    _ = 200 * B ^ 1102 := by rw [show 1102 = 2 + 1100 by decide,pow_add]; ring
    _ ≤ B ^ 1098 * B ^ 1102 := mul_le_mul_of_nonneg_right hh (pow_pos hp _).le
    _ = _ := by rw [← pow_add]

theorem fraction_budget (hB : 100 ≤ B) (hδ : δ ≤ 1 / B ^ 1100)
    (hg : g ≤ 1 / B ^ 1100) (hh : h ≤ 1 / B ^ 1100)
    (hQ : B ^ 1100 ≤ Q) (hv : v ≤ B ^ 2) :
    (δ + 4 * (g + h + 2 * (v / (Q / 10) ^ 2))) / (1 / B ^ 960) ≤ 1 / B ^ 50 := by
  have hB' : 1 ≤ B := by linarith
  have hp := zero_lt_one.trans_le hB'
  have he := saturation_variance_error hB hQ hv
  have hm : δ + 4 * (g + h + 2 * (v / (Q / 10) ^ 2)) ≤ 13 / B ^ 1100 := by
    rw [← mul_one_div 13 (B ^ 1100)]
    linarith only [hδ,hg,hh,he]
  refine (div_le_div_of_nonneg_right hm (by positivity)).trans ?_
  rw [one_div (B ^ 960), div_inv_eq_mul, div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  have hx := (show 13 ≤ B by linarith).trans (le_self_pow₀ hB' (show 90 ≠ 0 by decide))
  exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hx (pow_pos hp 960).le)
    (pow_pos hp 50).le).trans_eq (by rw [← pow_add, ← pow_add])

theorem sum_fraction_budget {ι : Type*} {S : Finset ι} {f d : ι → ℝ}
    (hB : 100 ≤ B) (hd : ∑ i ∈ S, d i ≤ S.card / B ^ 50)
    (h : ∀ i ∈ S, f i ≤ d i + 1 / B ^ 50) :
    ∑ i ∈ S, f i ≤ S.card / B ^ 40 := by
  have hB' : 1 ≤ B := by linarith
  have hp := zero_lt_one.trans_le hB'
  refine (sum_le_sum h).trans ?_
  rw [sum_add_distrib, sum_const, nsmul_eq_mul, ← mul_one_div (S.card : ℝ) (B ^ 40)]
  refine (add_le_add hd le_rfl).trans ?_
  rw [← mul_one_div (S.card : ℝ) (B ^ 50), ← mul_add]
  refine mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _)
  rw [← add_div, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  have hx := (show 1 + 1 ≤ B by linarith).trans (le_self_pow₀ hB' (show 10 ≠ 0 by decide))
  simpa only [← pow_add] using mul_le_mul_of_nonneg_right hx (pow_pos hp 40).le

end FPP3
