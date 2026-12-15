module

public import FPP3.Braids.JumpSeries
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Covering arbitrary endpoints by cells of a fixed width
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem labelCube_cover (hr : 0 < r) (y : BraidSpace) : ∃ k, y ∈ labelCube r k := by
  refine ⟨fun i => round (y i/r),fun i => ?_⟩
  have he := mul_le_mul_of_nonneg_left (abs_sub_round (y i/r)) hr.le
  rw [← abs_of_pos hr,← abs_mul,abs_of_pos hr,mul_sub,mul_div_cancel₀ _ hr.ne'] at he
  simpa only [mul_one_div] using he

theorem labelCube_zero (hx : ‖x‖ ≤ r/2) : x ∈ labelCube r 0 := by
  intro i
  have hi := PiLp.norm_apply_le x i
  simpa using hi.trans hx

theorem jumpCells_cover (hr : 0 < r) (hx : ‖x‖ ≤ r/2) (y : BraidSpace) :
    ∃ k, (x,y) ∈ jumpCells r k := by
  obtain ⟨k,hk⟩ := labelCube_cover hr y
  exact ⟨k,labelCube_zero hx,hk⟩

end FPP3
