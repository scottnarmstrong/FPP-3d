module

public import FPP3.Braids.UpperExpectation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The integral error from cutting a nonnegative observable at reciprocal height
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ε δ K a b : ℝ} {Y Z : Ω → ℝ}

theorem cap_error (hε : 0 < ε) (ha : 0 ≤ a) (hb : a^2 ≤ b) :
    a - min a (1/ε) ≤ ε*b := by
  rcases le_or_gt a (1/ε) with h|h
  · rw [min_eq_left h,sub_self]
    exact mul_nonneg hε.le ((sq_nonneg _).trans hb)
  rw [min_eq_right h.le]
  have hh := mul_le_mul_of_nonneg_left ((div_lt_iff₀ hε).mp h).le ha
  linarith only [hh,mul_le_mul_of_nonneg_left hb hε.le,(by positivity : 0 ≤ 1/ε)]

theorem integral_cap_error [IsFiniteMeasure P] (hε : 0 < ε)
    (hY : Measurable Y) (h₀ : ∀ ω, 0 ≤ Y ω)
    (hZ : Integrable Z P) (hs : ∀ ω, Y ω ^ 2 ≤ Z ω)
    (hK : (∫ ω, Z ω ∂P) ≤ K) :
    dist (∫ ω, Y ω ∂P) (∫ ω, min (Y ω) (1/ε) ∂P) ≤ ε*K := by
  have hi := integrable_quadratic hY hZ hs
  have hm : Integrable (fun ω => min (Y ω) (1/ε)) P := hi.inf (integrable_const _)
  have he := integral_mono hm hi (fun _ => min_le_left _ _)
  rw [Real.dist_eq,abs_of_nonneg (sub_nonneg.mpr he),← integral_sub hi hm]
  refine (integral_mono (hi.sub hm) (hZ.const_mul ε)
    (fun ω => cap_error hε (h₀ ω) (hs ω))).trans ?_
  rw [integral_const_mul]
  exact mul_le_mul_of_nonneg_left hK hε.le

end FPP3
