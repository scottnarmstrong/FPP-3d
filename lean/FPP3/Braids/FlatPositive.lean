module

public import FPP3.Braids.FlatShift
public import FPP3.Braids.FlatVariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Positive variance of the actual free-endpoint value at every point
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem unitFlat_memLp (hn : RationalNormalized ν) (ht : RationalStationary ν) (hp : RationalPressure ν)
    (x : BraidSpace) : MemLp (unitFlat x) 2 (ν : Measure RationalField) :=
  (unitFlat_law ht x).memLp_iff.mpr
    (memLp_two_of_absolute_exp (unitFlat_measurable 0) (flat_unit_exp hn hp))

theorem unitFlat_variance_pos (hn : RationalNormalized ν) (ht : RationalStationary ν) (hs : RationalShearInvariant ν) (hp : RationalPressure ν)
    (x : BraidSpace) : 0 < variance (unitFlat x) (ν : Measure RationalField) := by
  rw [(unitFlat_law ht x).variance_eq]
  exact flat_variance_pos hn ht hs hp (unitFlat_memLp hn ht hp 0)
    ((rational_coercive hp).mono fun _ hX => (flat_attained hX unitStep 0).isGLB)

end FPP3
