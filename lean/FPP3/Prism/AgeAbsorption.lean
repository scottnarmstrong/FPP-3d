module

public import FPP3.Prism.AgeWeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Balancing drift energy and the fine gradient comparison
-/

public section

open Real Finset Set
namespace FPP3

variable {m : ℕ} {u w τ R r s p Z P D E X F η : ℝ}

theorem age_slope_charge (hr : 0 < r) (hR : 0 < R) (he : R = r/(2:ℝ)^m)
    (hp : 0 < p) (hτ : τ ∈ Ioo (0:ℝ) 1) (hs : s = τ^4*p)
    (hF : 0 ≤ F) (hg : η/2*E ≤ X/√(R*s)+F) :
    4*(√R/√r)*((η*ageWeight m/128)*τ^2*E) ≤ ageWeight m*((X/√(p*r)+F)/16) := by
  have ht := hτ.1
  have hw := ageWeight_pos m
  have hl := radius_ratio hr he
  have hu : √R/√r ≤ 1 := hl.trans (pow_le_one₀ hw.le (ageWeight_le_one m))
  have hk := (mul_le_of_le_one_left (sq_nonneg τ) hu).trans (pow_le_one₀ ht.le hτ.2.le)
  have hh := mul_le_mul_of_nonneg_left hg
    (by positivity : 0 ≤ √R/√r*τ^2)
  rw [mul_add,quartic_radius hp hr hR hs] at hh
  have hi : √R/√r*τ^2*(X/(√R/√r*τ^2*√(p*r))) = X/√(p*r) := by field_simp
  rw [hi] at hh
  have hj := hh.trans (add_le_add_right (mul_le_of_le_one_left hF hk) _)
  linarith only [mul_le_mul_of_nonneg_left hj hw.le]

theorem age_energy_charge (hr : 0 < r) (he : R = r/(2:ℝ)^m)
    (hη : 0 < η) (hP : 0 ≤ P) (hD : 0 ≤ D) :
    4*(√R/√r)*(P + (1/(η*ageWeight m/128))*D) ≤ ageWeight m*(4*P+(512/η)*D) := by
  have hw := ageWeight_pos m
  have hl := radius_ratio hr he
  have hu : √R/√r ≤ ageWeight m := hl.trans (by rw [sq]; exact mul_le_of_le_one_left hw.le (ageWeight_le_one m))
  rw [mul_add,mul_add]
  refine add_le_add (by linarith only [mul_le_mul_of_nonneg_right hu hP]) ?_
  refine le_trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hl (by norm_num : (0:ℝ) ≤ 4)) (by positivity)) ?_
  exact le_of_eq (by field_simp; ring)

theorem age_absorption (hr : 0 < r) (hR : 0 < R) (he : R = r/(2:ℝ)^m)
    (hp : 0 < p) (hτ : τ ∈ Ioo (0:ℝ) 1) (hs : s = τ^4*p)
    (hη : 0 < η) (hP : 0 ≤ P) (hD : 0 ≤ D) (hF : 0 ≤ F)
    (hg : η/2*E ≤ X/√(R*s)+F)
    (hz : (-τ/√R)*Z ≤ P + (1/(η*ageWeight m/128))*D + ((η*ageWeight m/128)*τ^2)*E) :
    -(4*τ/√r)*Z ≤ ageWeight m*((X/√(p*r)+F)/16 + 4*P + (512/η)*D) := by
  have hh := mul_le_mul_of_nonneg_left hz (by positivity : 0 ≤ 4*(√R/√r))
  have hi : 4*(√R/√r)*(-τ/√R*Z) = -(4*τ/√r)*Z := by field_simp
  rw [hi,mul_add] at hh
  refine hh.trans ?_
  linarith only [age_slope_charge hr hR he hp hτ hs hF hg,age_energy_charge hr he hη hP hD]

end FPP3
