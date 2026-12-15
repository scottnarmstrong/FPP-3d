module

public import FPP3.Braids.EvaluationLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Observing products of fields
-/

@[expose] public section

open MeasureTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {I : Type*}
variable {E Z : Type*} [MeasurableSpace E] {e : E → Z → ℝ}

noncomputable def productObservation (I : Type*) (e : E → Z → ℝ) (x : I → E)
    (z : I × Z) : ℝ := e (x z.1) z.2

theorem productObservation_measurable (I : Type*) (he : Measurable e) :
    Measurable (productObservation I e) :=
  .of_eval fun z => ((measurable_pi_apply z.2).comp he).comp (measurable_pi_apply z.1)

theorem measurable_via_observations (hgen : Measurable[(inferInstance : MeasurableSpace (Z → ℝ)).comap e] (@id E))
    {g : Ω → E} (hg : Measurable (e ∘ g)) : Measurable g :=
  hgen.comp (measurable_comap_iff.mpr hg)

theorem measurable_via_product (hgen : Measurable[(inferInstance : MeasurableSpace (Z → ℝ)).comap e] (@id E))
    {g : Ω → I → E} (hg : Measurable (productObservation I e ∘ g)) : Measurable g :=
  .of_eval (fun i => measurable_via_observations hgen
    (.of_eval (fun z => (measurable_pi_apply (i,z)).comp hg)))

theorem productObservation_generates (I : Type*) (hgen : Measurable[(inferInstance : MeasurableSpace (Z → ℝ)).comap e] (@id E)) :
    Measurable[(inferInstance : MeasurableSpace (I × Z → ℝ)).comap
      (productObservation I e)] (@id (I → E)) :=
  @measurable_via_product (I → E)
    ((inferInstance : MeasurableSpace (I × Z → ℝ)).comap (productObservation I e))
    I E Z _ e hgen id (comap_measurable (productObservation I e))

end FPP3
