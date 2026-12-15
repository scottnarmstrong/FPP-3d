module

public import FPP3.Prism.Cosine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two estimates for a difference of cosine tests
-/

@[expose] public section

open Real
namespace FPP3

variable {τ : ℝ}


noncomputable def cosineDifference (τ a n : ℝ) : ℝ :=
  cosineTest τ (a+n) - cosineTest τ a

theorem cosineDifference_bound (τ a n : ℝ) : |cosineDifference τ a n| ≤ 4*τ^2 := by
  unfold cosineDifference
  rw [abs_le]
  constructor <;> linarith only [cosineTest_nonneg τ (a+n),cosineTest_nonneg τ a,
    cosineTest_le τ (a+n),cosineTest_le τ a]

theorem cosineDifference_shift (ht : 0 < τ) (a n m : ℝ) :
    |cosineDifference τ a n - cosineDifference τ a m| ≤ 2*τ*|n-m| := by
  rw [cosineDifference,cosineDifference,sub_sub_sub_cancel_right]
  simpa only [add_sub_add_left_eq_sub] using cosineTest_lipschitz ht (a+n) (a+m)

theorem cosineDifference_le (ht : 0 < τ) (a n : ℝ) :
    |cosineDifference τ a n| ≤ 2*τ*|n| := by
  simpa only [cosineDifference,add_sub_cancel_left] using cosineTest_lipschitz ht (a+n) a

theorem cosineDifference_sin (τ a n : ℝ) :
    cosineDifference τ a n = 4*τ^2*sin (n/(2*τ))*sin ((2*a+n)/(2*τ)) := by
  rw [cosineDifference,cosineTest,cosineTest,← mul_sub,sub_sub_sub_cancel_left,cos_sub_cos,
    show (a/τ+(a+n)/τ)/2=(2*a+n)/(2*τ) by ring,
    show (a/τ-(a+n)/τ)/2=-(n/(2*τ)) by ring,sin_neg]
  ring

theorem cosineDifference_base (ht : 0 < τ) (a b n : ℝ) :
    |cosineDifference τ a n - cosineDifference τ b n| ≤ 2*|n| * |a-b| := by
  rw [cosineDifference_sin,cosineDifference_sin,← mul_sub,abs_mul,abs_mul,
    abs_of_nonneg (by positivity : 0 ≤ 4*τ^2)]
  refine (mul_le_mul (mul_le_mul_of_nonneg_left abs_sin_le_abs (by positivity))
    (abs_sin_sub_sin_le _ _) (abs_nonneg _) (by positivity)).trans_eq ?_
  rw [show (2*a+n)/(2*τ) - (2*b+n)/(2*τ) = (a-b)/τ by ring,abs_div,abs_div,
    abs_of_pos ht,abs_of_pos (by positivity : 0 < 2*τ)]
  field_simp
  ring

theorem cosineDifference_sq (ht : 0 < τ) (a b n m : ℝ) :
    (cosineDifference τ a n - cosineDifference τ b m)^2 ≤
      8*τ^2*(n-m)^2 + 8*m^2*(a-b)^2 := by
  have hh := (abs_sub_le (cosineDifference τ a n) (cosineDifference τ a m) (cosineDifference τ b m)).trans
    (add_le_add (cosineDifference_shift ht a n m) (cosineDifference_base ht a b m))
  have he := sq_le_sq.mpr (hh.trans (le_abs_self _))
  have hu := sq_nonneg (2*τ*|n-m| - 2*|m| * |a-b|)
  have hv := add_le_add he hu
  simp only [add_pow_two,sub_pow_two,mul_pow,sq_abs] at hv
  linarith only [hv]

end FPP3
