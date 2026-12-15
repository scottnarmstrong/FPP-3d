module

public import FPP3.Braids.FlatRestriction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Continuity of the free-endpoint profile on every coercive slice
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem flatPrice_continuous (hX : RationalCoercive X) (i : RationalStep) :
    Continuous (flatPrice i X) := by
  rw [continuous_iff_continuousAt]
  intro x
  obtain ⟨K,hK,he⟩ := flat_compact_restriction hX i (‖x‖+1)
  have hc := hK.continuous_sInf (f := fun x y => X i (x,y)) (X i).continuous
  refine (hc.continuousAt (x := x)).congr_of_eventuallyEq ?_
  filter_upwards [continuous_norm.continuousAt.eventually
    (ge_mem_nhds (show ‖x‖ < ‖x‖+1 by linarith))] with y hy
  exact he y hy

end FPP3
