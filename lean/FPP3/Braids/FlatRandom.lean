module

public import FPP3.Braids.FlatLower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The flat endpoint value cannot be deterministic
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem flat_random (hn : RationalNormalized ν) (ht : RationalStationary ν) (hs : RationalShearInvariant ν) (hp : RationalPressure ν)
    (c : ℝ) :
    ¬ (∀ᵐ X ∂(ν : Measure RationalField), IsGLB (Set.range (fun y : BraidSpace => X unitStep (0,y))) c) := by
  intro h
  have hh : ∀ᵐ X ∂(ν : Measure RationalField), rationalOrigin unitStep X ∈ Ici c :=
    h.mono fun _ hX => hX.1 ⟨0,rfl⟩
  apply unit_origin_random hn ht hs hp c
  filter_upwards [h,rationalCorrection_ae_forall ht hs unitStep isClosed_Ici hh] with X hX hX'
  exact flat_lower_origin hX hX'

end FPP3
