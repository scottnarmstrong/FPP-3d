module

public import FPP3.Prism.PredictionWeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Curvature through the cutoff and floor

A midpoint bound for the cost and a squared bound on either change
give a product inequality for the three weights. The floor is
preserved by the arithmetic-geometric mean inequality.
-/

public section

open Real

namespace FPP3

variable {x y z Q δ C K : ℝ}

theorem scaled_cut_tangent (hQ : 0 < Q) (x y : ℝ) :
    Q * cutValue (y / Q) ≤ Q * cutValue (x / Q) +
      cutSlope (x / Q) * (y - x) + (y - x) ^ 2 / Q := by
  refine (mul_le_mul_of_nonneg_left (cut_tangent (x / Q) (y / Q)).2 hQ.le).trans_eq ?_
  rw [← sub_div]
  field_simp

theorem scaled_cut_midpoint (hQ : 0 < Q) (hC : 0 ≤ C)
    (h : x + y ≤ 2*z + 2*C) (hx : (x-z)^2 ≤ K) (hy : (y-z)^2 ≤ K) :
    cutValue (x / Q) + cutValue (y / Q) ≤ 2 * cutValue (z / Q) + 2 * ((C + K/Q) / Q) := by
  have hs := cutSlope_bounds (z/Q)
  have he := mul_le_mul_of_nonneg_left h hs.1
  have hh := mul_le_mul_of_nonneg_right hs.2 hC
  have hi := div_le_div_of_nonneg_right hx hQ.le
  have hj := div_le_div_of_nonneg_right hy hQ.le
  rw [← mul_le_mul_iff_right₀ hQ,mul_add Q (2 * _),mul_left_comm Q 2 ((C + K / Q) / Q),
    mul_div_cancel₀ _ hQ.ne']
  linarith only [he,hh,hi,hj,scaled_cut_tangent hQ z x,scaled_cut_tangent hQ z y]

theorem midpoint_add_floor {a b m q : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hm : 0 ≤ m)
    (hδ : 0 ≤ δ) (hq : 0 ≤ q) (hq' : q ≤ 1) (h : (q*m)^2 ≤ a*b) :
    (q * (m + δ))^2 ≤ (a+δ) * (b+δ) := by
  have hh : 2 * (q*m) ≤ a+b := by
    by_contra! hgt
    have hu := pow_lt_pow_left₀ hgt (add_nonneg ha hb) (show 2 ≠ 0 by decide)
    nlinarith only [h,hu,sq_nonneg (a-b)]
  rw [mul_add]
  refine (pow_le_pow_left₀ (by positivity)
    (add_le_add le_rfl (mul_le_of_le_one_left hδ hq')) 2).trans ?_
  linarith only [h,mul_le_mul_of_nonneg_right hh hδ]

theorem midpoint_weight (hQ : 0 < Q) (hC : 0 ≤ C) (hδ : 0 ≤ δ)
    (h : x + y ≤ 2*z + 2*C) (hx : (x-z)^2 ≤ K) (hy : (y-z)^2 ≤ K) :
    (exp (-((C + K/Q) / Q)) * predictionWeight Q δ z) ^ 2 ≤
      predictionWeight Q δ x * predictionWeight Q δ y := by
  have hK := (sq_nonneg _).trans hx
  refine midpoint_add_floor (exp_pos _).le (exp_pos _).le (exp_pos _).le hδ (exp_pos _).le
    (exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity))) ?_
  unfold cutWeight
  rw [← exp_add,← exp_nat_mul,← exp_add,exp_le_exp]
  push_cast
  linarith only [scaled_cut_midpoint hQ hC h hx hy]

end FPP3
