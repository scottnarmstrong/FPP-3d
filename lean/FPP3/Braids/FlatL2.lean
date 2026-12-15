module

public import FPP3.Braids.CovarianceInner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mean-square continuity of the free-endpoint field
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem unitFlat_continuous_ae (hp : RationalPressure ν) :
    ∀ᵐ X ∂(ν : Measure RationalField), Continuous (fun x => unitFlat x X) :=
  (rational_coercive hp).mono fun _ hX => flatPrice_continuous hX unitStep

theorem unitFlat_L2_continuous (hn : RationalNormalized ν) (ht : RationalStationary ν) (hp : RationalPressure ν) :
    Continuous (fun x => (unitFlat_memLp hn ht hp x).toLp (unitFlat x)) :=
  stationary_L2_continuous (unitFlat_memLp hn ht hp) (unitFlat_law ht) (unitFlat_continuous_ae hp)

end FPP3
