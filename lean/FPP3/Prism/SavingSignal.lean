module

public import FPP3.Prism.SavingPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Size of the first-level signal

The band between the inverse eleventh and inverse tenth powers
of the logarithmic cutoff contains the initial dyadic row.
The linear gain dominates both the conditional drift and the
quadratic Taylor error.
-/

@[expose] public section

open Real

namespace FPP3

variable {a b c s n r B L p D H I A β Q : ℝ}

noncomputable def redrawCoefficient (D H I c : ℝ) : ℝ :=
  (9 * D * (H * I) ^ 2 + D * (H * I)) * (10 * coneSlope c)

theorem signal_lower (hL : 0 < L) (hA : 1 / L ≤ A) (hl : 1 / L ^ 11 ≤ p * r) :
    1 / L ^ 6 ≤ √(p * (A * r)) := by
  have he : (1 / L ^ 6) ^ 2 = (1 / L ^ 11) * (1 / L) := by
    rw [div_pow,one_pow,← pow_mul,div_mul_div_comm,one_mul,← pow_succ]
  rw [← sqrt_sq (by positivity : 0 ≤ 1 / L ^ 6),he]
  refine sqrt_le_sqrt ?_
  rw [show p * (A*r) = p*r*A by ring]
  exact mul_le_mul hl hA (by positivity) (le_trans (by positivity) hl)

theorem signal_upper (hL : 1 ≤ L) (hA : 0 ≤ A) (ha : A ≤ L)
    (hu : p * r ≤ 1 / L ^ 10) : √(p * (A * r)) ≤ 1 := by
  have hp := zero_lt_one.trans_le hL
  rw [sqrt_le_one,show p * (A*r) = A*(p*r) by ring]
  refine (mul_le_mul_of_nonneg_left hu hA).trans ?_
  rw [mul_one_div,div_le_one (by positivity)]
  exact ha.trans (le_self_pow₀ hL (by decide))

theorem redrawCost_bound (hD : 0 ≤ D) (hH : 0 ≤ H) (hI : 0 ≤ I)
    (hc : 0 < c) (hp : 0 ≤ p) (hr : 0 ≤ r) (hL : 1 ≤ L) :
    redrawCostError D H I p L (5 * coneSlope c * (2*r)) ≤
      redrawCoefficient D H I c * (p*r) * L ^ 2 := by
  have hcone : 0 ≤ coneSlope c := by linarith only [coneSlope_lower hc]
  have hh := mul_le_mul_of_nonneg_left (le_self_pow₀ hL (by decide : 2 ≠ 0))
    (show 0 ≤ D * p * H * I * (5 * coneSlope c * (2*r)) by positivity)
  unfold redrawCostError redrawCoefficient
  rw [mul_pow,mul_pow,mul_pow,sq_sqrt hp]
  linarith only [hh]

theorem redrawCost_small (hD : 0 ≤ D) (hH : 0 ≤ H) (hI : 0 ≤ I)
    (hc : 0 < c) (hp : 0 ≤ p) (hr : 0 ≤ r) (hL : 1 ≤ L)
    (hC : 2 * redrawCoefficient D H I c ≤ L) (hA : 1 / L ≤ A)
    (hl : 1 / L ^ 11 ≤ p * r) (hu : p * r ≤ 1 / L ^ 10) :
    redrawCostError D H I p L (5 * coneSlope c * (2*r)) ≤ √(p * (A*r)) / 2 := by
  have hl' := zero_lt_one.trans_le hL
  have hcone : 0 ≤ coneSlope c := by linarith only [coneSlope_lower hc]
  have hC' : 0 ≤ redrawCoefficient D H I c := by unfold redrawCoefficient; positivity
  refine (redrawCost_bound hD hH hI hc hp hr hL).trans ?_
  refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hu hC') (sq_nonneg _)).trans ?_
  refine le_trans ?_ (div_le_div_of_nonneg_right (signal_lower hl' hA hl) (by norm_num))
  field_simp
  rw [mul_comm]
  exact hC.trans (le_self_pow₀ hL (by decide : 2 ≠ 0))

end FPP3
