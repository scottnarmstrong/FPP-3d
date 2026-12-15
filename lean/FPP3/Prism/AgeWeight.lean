module

public import FPP3.Prism.ProfileRatePartition
public import FPP3.Prism.PrefixChargeBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A summable tilt for the physical age intervals
-/

@[expose] public section

open Real Finset Set
namespace FPP3

variable {m : ℕ} {u w τ R r s p Z P D E X F η : ℝ}

noncomputable def ageWeight (m : ℕ) : ℝ := (7/8:ℝ)^m

theorem ageWeight_pos (m : ℕ) : 0 < ageWeight m := by unfold ageWeight; positivity

theorem ageWeight_le_one (m : ℕ) : ageWeight m ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

theorem ageWeight_sq (m : ℕ) :
    √((1:ℝ)/(2:ℝ)^m) ≤ ageWeight m^2 := by
  apply le_of_sq_le_sq _ (sq_nonneg _)
  rw [sq_sqrt (by positivity),one_div,← inv_pow,ageWeight,← pow_mul,← pow_mul,
    mul_comm m,pow_mul]
  exact pow_le_pow_left₀ (by norm_num) (by norm_num) _

theorem ageWeight_sum (N : ℕ) :
    (∑ m ∈ range N, ageWeight m) ≤ 8 := by
  unfold ageWeight
  rw [geom_sum_eq (by norm_num : (7/8:ℝ) ≠ 1)]
  rw [div_le_iff_of_neg (by norm_num : (7/8:ℝ)-1 < 0)]
  linarith only [show 0 ≤ (7/8:ℝ)^N by positivity]

theorem radius_ratio (hr : 0 < r) (he : R = r/(2:ℝ)^m) :
    √R/√r ≤ ageWeight m^2 := by
  rw [← sqrt_div (by rw [he]; positivity),he,show r/(2:ℝ)^m/r = 1/(2:ℝ)^m by field_simp]
  exact ageWeight_sq m

theorem quartic_radius (hp : 0 < p) (hr : 0 < r) (hR : 0 < R)
    (hs : s = τ^4*p) :
    √(R*s) = (√R/√r)*τ^2*√(p*r) := by
  rw [hs,sqrt_mul hR.le,sqrt_mul (by positivity),show τ^4 = (τ^2)^2 by ring,
    sqrt_sq (sq_nonneg _),sqrt_mul hp.le]
  field_simp

end FPP3
