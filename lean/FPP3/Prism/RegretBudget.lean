module

public import FPP3.Prism.TripRegretBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An explicit charge in terms of the scale count and information per plane
-/

@[expose] public section

open Real Finset Set
open scoped BigOperators

namespace FPP3

variable {J : ℕ} {n a b c D E L K : ℝ} {F X Y Z : ℕ → ℕ → ℕ → ℝ}
variable {η θ : ℝ}

noncomputable def regretBudget (E η θ K L : ℝ) : ℝ :=
  16/K + 38400*(driftBudget E η θ K L/K)

theorem regretBudget_nonneg (hK : 0 ≤ K) (hL : 0 ≤ L)
    (hη : 0 < η) (hθ : 0 < θ) (E : ℝ) :
    0 ≤ regretBudget E η θ K L := by
  have hh := driftBudget_nonneg hη hθ hL E K
  unfold regretBudget
  positivity

theorem regretBudget_bound (hK : 20 ≤ scaleCount n) (hJ : J ≤ scaleCount n)
    (hL : 0 ≤ L) (hη : 0 < η) (hθ : 0 < θ) (E : ℝ) :
    8*((J:ℝ)+1)*(1/((scaleCount n):ℝ)^2) +
      2*(960 * driftBudget E η θ ((scaleCount n):ℝ) L)/((exposureLevels n).card:ℝ) ≤
      regretBudget E η θ ((scaleCount n):ℝ) L := by
  have hk : 1 ≤ ((scaleCount n):ℝ) := by exact_mod_cast (show 1 ≤ scaleCount n by omega)
  have hk' := zero_lt_one.trans_le hk
  have hj : (J:ℝ) ≤ ((scaleCount n):ℝ) := by exact_mod_cast hJ
  have hm : 0 < ((exposureLevels n).card:ℝ) := Nat.cast_pos.mpr (exposureLevels_nonempty hK).card_pos
  have hm' : ((scaleCount n):ℝ) ≤ 20*((exposureLevels n).card:ℝ) := by exact_mod_cast (exposureLevels_card hK).1
  have hh := driftBudget_nonneg hη hθ hL E ((scaleCount n):ℝ)
  unfold regretBudget
  refine add_le_add ?_ ?_
  · field_simp
    linarith only [hk,hj]
  field_simp
  linarith only [mul_le_mul_of_nonneg_right hm' hh]

end FPP3
