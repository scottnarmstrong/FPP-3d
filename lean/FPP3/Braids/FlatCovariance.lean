module

public import FPP3.Braids.FlatL2
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Continuity of the spatial covariance and strict positivity at zero
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

noncomputable def flatCovariance (ν : ProbabilityMeasure RationalField) (x : BraidSpace) : ℝ :=
  covariance (unitFlat 0) (unitFlat x) (ν : Measure RationalField)

theorem flatCovariance_continuous (hn : RationalNormalized ν) (ht : RationalStationary ν) (hp : RationalPressure ν) :
    Continuous (flatCovariance ν) :=
  stationary_covariance_continuous (unitFlat_memLp hn ht hp) (unitFlat_law ht)
    (unitFlat_continuous_ae hp)

theorem flatCovariance_zero (ν : ProbabilityMeasure RationalField) :
    flatCovariance ν 0 = variance (unitFlat 0) (ν : Measure RationalField) :=
  covariance_self (unitFlat_measurable 0).aemeasurable

theorem flatCovariance_pos (hn : RationalNormalized ν) (ht : RationalStationary ν) (hs : RationalShearInvariant ν) (hp : RationalPressure ν) :
    0 < flatCovariance ν 0 := by
  rw [flatCovariance_zero]
  exact unitFlat_variance_pos hn ht hs hp 0

end FPP3
