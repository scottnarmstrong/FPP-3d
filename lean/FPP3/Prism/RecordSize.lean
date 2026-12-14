module

public import FPP3.Prism.RecordPlanes
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Size of the likely position list

The displacement cutoff is set by rotation at deviation B to the
power 40. The mesh can be as fine as the inverse hundredth power of B.
-/

public section

open Real

namespace FPP3

variable {a b c B n H u : ℝ}

theorem positionCount_le (hu : 0 < u) (hH : u ≤ H) :
    (positionCount u H : ℝ) ≤ (11 * H / u) ^ 2 := by
  have hh : 0 ≤ 2 * (H + u) / u := by have := hu.trans_le hH; positivity
  have hc := (Nat.ceil_lt_add_one hh).le
  unfold positionCount
  push_cast
  refine pow_le_pow_left₀ (by positivity) ?_ 2
  rw [le_div_iff₀ hu]
  rw [← sub_le_iff_le_add, le_div_iff₀ hu] at hc
  linarith only [hc, hH]

theorem record_position_count (hB : 100 ≤ B) (hK : turnFactor a b c ≤ B)
    (hn : 1 ≤ n) (hu : 0 < u) (hu' : u ≤ 1) (hm : 1 / B ^ 100 ≤ u) :
    (positionCount u (rotationRadius a b c n (B ^ 40)) : ℝ) ≤ n * B ^ 250 := by
  have hB' : 1 ≤ B := by linarith
  have hp := zero_lt_one.trans_le hB'
  have hn' := zero_lt_one.trans_le hn
  have hk := turnFactor_one a b c
  have hrad : 1 ≤ √(n * B ^ 40) := one_le_sqrt.mpr (one_le_mul_of_one_le_of_one_le hn
    (one_le_pow₀ hB'))
  have hh : u ≤ rotationRadius a b c n (B ^ 40) :=
    hu'.trans (one_le_mul_of_one_le_of_one_le
      (one_le_mul_of_one_le_of_one_le (by norm_num) hk) hrad)
  refine (positionCount_le hu hh).trans ?_
  have hi : 1 ≤ B ^ 100 * u := (div_le_iff₀' (by positivity)).mp hm
  have hu₁ : 11 * rotationRadius a b c n (B ^ 40) / u ≤
      B ^ 102 * √(n * B ^ 40) := by
    rw [div_le_iff₀ hu]
    unfold rotationRadius
    calc
      _ = 88 * turnFactor a b c * √(n * B ^ 40) := by ring
      _ ≤ B * B * √(n * B ^ 40) :=
        mul_le_mul_of_nonneg_right (mul_le_mul (by linarith) hK (zero_le_one.trans hk) hp.le)
          (sqrt_nonneg _)
      _ ≤ B * B * √(n * B ^ 40) * (B ^ 100 * u) :=
        le_mul_of_one_le_right (by positivity) hi
      _ = _ := by ring
  have hpos : 0 ≤ 11 * rotationRadius a b c n (B ^ 40) / u := by
    have := hu.trans_le hh
    positivity
  refine (pow_le_pow_left₀ hpos hu₁ 2).trans ?_
  rw [mul_pow, sq_sqrt (by positivity)]
  exact le_trans (show (B ^ 102) ^ 2 * (n * B ^ 40) ≤ n * B ^ 244 by ring_nf; exact le_rfl)
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hB' (by decide)) hn'.le)

end FPP3
