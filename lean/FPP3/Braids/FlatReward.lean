module

public import FPP3.Braids.FlatContinuity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A local bound for the negative exponential of the free-endpoint value
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem flat_reward_le (hX : RationalCoercive X) (hr : 0 < r) (hR : 0 < R)
    (hs : Summable (fun k => jumpReward i r R k X)) (hx : ‖x‖ ≤ r/2) :
    exp (-R * flatPrice i X x) ≤ (∑' k, jumpReward i r R k X) := by
  obtain ⟨y,hy⟩ := (flat_attained hX i x).1
  obtain ⟨k,hk⟩ := jumpCells_cover hr hx y
  rw [← hy]
  exact (le_jumpReward i hr.le hR X hk).trans
    (hs.le_tsum k (fun _ _ => (jumpReward_pos _ _ _ _ _).le))

theorem flat_reward_integrable (hp : RationalPressure ν) (i : RationalStep)
    (x : BraidSpace) (hR : 0 < R) :
    Integrable (fun X => exp (-R * flatPrice i X x)) (ν : Measure RationalField) := by
  have hr : 0 < 2 * ‖x‖ + 1 := by positivity
  obtain ⟨ha,hi⟩ := jump_series hp i hr hR
  refine hi.mono' ((measurable_const.mul (flatPrice_measurable_at i x)).exp).aestronglyMeasurable ?_
  filter_upwards [rational_coercive hp,ha] with X hX hs
  rw [Real.norm_eq_abs,abs_of_pos (exp_pos _)]
  exact flat_reward_le hX hr hR hs (by linarith)

end FPP3
