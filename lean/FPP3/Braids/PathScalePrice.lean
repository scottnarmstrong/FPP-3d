module

public import FPP3.Braids.PathScalePowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The loss from the boundary price is lower order at every distance
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}


theorem pathScale_slope (hH : 1 ≤ H) (hU : 1 ≤ U) (hu : 0 < u) (hu' : u ≤ U)
    (hr : 0 < r) (ht : u ≤ 1/(r:ℝ)) (hv : v ≤ (r:ℝ)^((21:ℝ)/100)) :
    u * v ≤ pathScale H U := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hh := Real.rpow_le_one (mul_nonneg hu.le hp.le) ((le_div_iff₀ hp).mp ht)
    (by norm_num : (0:ℝ) ≤ 21/100)
  have he : u * (r:ℝ)^((21:ℝ)/100) ≤ u^((79:ℝ)/100) := by
    have hc := mul_le_mul_of_nonneg_left hh (show 0 ≤ u^((79:ℝ)/100) by positivity)
    rw [Real.mul_rpow hu.le hp.le,← mul_assoc,← Real.rpow_add hu,
      show (79:ℝ)/100+21/100=1 by norm_num,Real.rpow_one,mul_one] at hc
    exact hc
  exact (mul_le_mul_of_nonneg_left hv hu.le).trans (he.trans
    ((Real.rpow_le_rpow hu.le hu' (by norm_num)).trans
      ((Real.rpow_le_rpow_of_exponent_le hU (by norm_num : (79:ℝ)/100 ≤ 83/100)).trans
        (pathScale_power (zero_le_one.trans hH) U))))

theorem pathScale_correction (h : LocalCorrection X r L)
    (hL : 0 ≤ L) (hH : 1 ≤ H) (hU : 1 ≤ U) (hM : 1 ≤ M)
    (hu' : u ≤ U) (hh : LocalHorizon r a b (3*U)) (hab : a < b)
    (hx : ‖x‖ ≤ 3*M*pathScale H U) (hy : ‖y‖ ≤ 3*M*pathScale H U) :
    u * |rationalError X a b x y| ≤ 9 * L * (M * (pathScale H U)^2) := by
  have hp := zero_le_one.trans hU
  have hq := zero_le_one.trans hM
  have ht := pathScale_one hH hp
  have hc := h _ _ _ hh hab _ (one_le_mul_of_one_le_of_one_le
    (by linarith only [hM] : 1 ≤ 3*M) ht) _ _ hx hy
  have hs := shellTime_le_one (sub_nonneg.mpr (show (a:ℝ) ≤ b by exact_mod_cast hab.le))
  have hr := zero_le_one.trans ht
  have hb := hc.trans (mul_le_mul_of_nonneg_right
    (mul_le_of_le_one_right (by positivity) hs) (by positivity))
  refine (mul_le_mul hu' hb (abs_nonneg _) hp).trans ?_
  refine le_trans ?_ ((mul_le_mul_of_nonneg_left (pathScale_price hH hU hM) hL).trans_eq
    (by ring))
  exact le_of_eq (by ring)

end FPP3
