module

public import FPP3.Prism.Cosine
public import FPP3.Prism.ResponseTaylor
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A Taylor bound localized to the large values of the linear form
-/

@[expose] public section

open Real

namespace FPP3

variable {τ x y z u : ℝ}

noncomputable def cosineLoss (τ x : ℝ) : ℝ := x^2 - cosineTest τ x

noncomputable def cosineLossSlope (τ x : ℝ) : ℝ := 2*x - 2*τ*sin (x/τ)

theorem cosineLoss_deriv (_hτ : 0 < τ) (x : ℝ) :
    HasDerivAt (cosineLoss τ) (cosineLossSlope τ x) x := by
  have hh := ((hasDerivAt_id' x).pow 2).sub
    (((((hasDerivAt_id' x).div_const τ).cos).const_sub 1).const_mul (2*τ^2))
  convert hh using 1
  · rfl
  unfold cosineLossSlope
  push_cast
  field_simp

theorem cosineLossSlope_deriv (hτ : 0 < τ) (x : ℝ) :
    HasDerivAt (cosineLossSlope τ) (2*(1-cos (x/τ))) x := by
  have hh := ((hasDerivAt_id' x).const_mul 2).sub
    ((((hasDerivAt_id' x).div_const τ).sin).const_mul (2*τ))
  convert hh using 1
  · rfl
  field_simp

theorem cosineLossSlope_bound (hτ : 0 < τ) (x : ℝ) :
    |cosineLossSlope τ x| ≤ 4*|x| := by
  refine (abs_sub _ _).trans ?_
  rw [abs_mul,abs_mul,abs_of_pos (by positivity : 0 < 2*τ),
    abs_of_pos (by norm_num : (0:ℝ) < 2)]
  have he := mul_le_mul_of_nonneg_left (abs_sin_le_abs : |sin (x/τ)| ≤ |x/τ|) (by positivity : 0 < 2*τ).le
  rw [abs_div,abs_of_pos hτ, mul_assoc 2 τ (|x|/τ),mul_div_cancel₀ _ hτ.ne'] at he
  linarith only [he]

theorem cosineLoss_curvature (hτ : 0 < τ) (hz : |z-x| ≤ |u|) :
    |2*(1-cos (z/τ))| ≤ 4*min 1 (x^2/τ^2) + 2*u^2/τ^2 := by
  rw [abs_of_nonneg (mul_nonneg (by norm_num) (sub_nonneg.mpr (cos_le_one _)))]
  rcases le_total 1 (x^2/τ^2) with h | h
  · rw [min_eq_left h]
    linarith only [neg_one_le_cos (z/τ),show 0 ≤ 2*u^2/τ^2 by positivity]
  rw [min_eq_right h]
  have he := one_sub_cos_le_half_sq (z/τ)
  rw [div_pow] at he
  have hu := sq_le_sq.mpr hz
  have hv : z^2 ≤ 4*x^2 + 2*u^2 := by
    linarith only [hu,sq_nonneg (z-2*x),sq_nonneg x]
  have ht := div_le_div_of_nonneg_right hv (sq_nonneg τ)
  rw [add_div,mul_div_assoc] at ht
  linarith only [ht,he]

theorem cosineLoss_taylor (hτ : 0 < τ) (x u : ℝ) :
    |cosineLoss τ (x+u) - cosineLoss τ x - cosineLossSlope τ x * u| ≤
      4*(u^2 * min 1 (x^2/τ^2)) + (2/τ^2)*u^4 := by
  obtain ⟨y,hy,he⟩ := scalar_mean (fun t => (cosineLoss_deriv hτ t).differentiableAt) x (x+u)
  rw [add_sub_cancel_left] at hy he
  rw [(cosineLoss_deriv hτ y).deriv] at he
  obtain ⟨z,hz,hf⟩ := scalar_mean (fun t => (cosineLossSlope_deriv hτ t).differentiableAt) x y
  rw [(cosineLossSlope_deriv hτ z).deriv] at hf
  rw [he,← sub_mul,hf,abs_mul,abs_mul]
  have ht := cosineLoss_curvature hτ (hz.trans hy)
  refine (mul_le_mul_of_nonneg_right (mul_le_mul ht hy (abs_nonneg _) ((abs_nonneg _).trans ht))
    (abs_nonneg u)).trans_eq ?_
  rw [mul_assoc,← sq,sq_abs]
  ring

end FPP3
