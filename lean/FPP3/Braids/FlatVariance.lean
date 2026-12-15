module

public import FPP3.Braids.FlatRandom
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Any square-integrable representative of the flat infimum has positive variance
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem flat_variance_pos (hn : RationalNormalized ν) (ht : RationalStationary ν) (hs : RationalShearInvariant ν) (hp : RationalPressure ν)
    {V : RationalField → ℝ} (hi : MemLp V 2 (ν : Measure RationalField))
    (hv : ∀ᵐ X ∂(ν : Measure RationalField), IsGLB (Set.range (fun y : BraidSpace => X unitStep (0,y))) (V X)) :
    0 < variance V (ν : Measure RationalField) := by
  refine lt_of_le_of_ne (variance_nonneg _ _) fun he => ?_
  apply flat_random hn ht hs hp (∫ X, V X ∂(ν : Measure RationalField))
  filter_upwards [hv,ae_eq_integral_of_variance_eq_zero hi he.symm] with X hX hX'
  rw [← hX']
  exact hX

end FPP3
