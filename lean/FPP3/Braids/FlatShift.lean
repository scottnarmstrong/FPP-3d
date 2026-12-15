module

public import FPP3.Braids.FlatMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial translation of the free-endpoint value
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem flatPrice_shift (i : RationalStep) (v x : BraidSpace) (X : RationalField) :
    flatPrice i (translateRational 0 v X) x = flatPrice i X (x+v) := by
  change (⨅ y, X (translateStep 0 i) (x+v,y+v)) = ⨅ y, X i (x+v,y)
  rw [translateStep_zero]
  exact (Equiv.addRight v).iInf_comp (g := fun y => X i (x+v,y))

theorem unitFlat_shift (v x : BraidSpace) :
    unitFlat x ∘ translateRational 0 v = unitFlat (x+v) :=
  funext (flatPrice_shift unitStep v x)

theorem unitFlat_law (ht : RationalStationary ν) (x : BraidSpace) :
    IdentDistrib (unitFlat x) (unitFlat 0) (ν : Measure RationalField) (ν : Measure RationalField) := by
  refine ⟨(unitFlat_measurable x).aemeasurable,(unitFlat_measurable 0).aemeasurable,?_⟩
  have he : unitFlat 0 ∘ translateRational 0 x = unitFlat x := by
    rw [unitFlat_shift,zero_add]
  rw [← he,← Measure.map_map (unitFlat_measurable 0) (ht 0 x).measurable,(ht 0 x).map_eq]

end FPP3
