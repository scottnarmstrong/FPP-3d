module

public import FPP3.Braids.ObservedProduct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lifting independence from finite observation arrays to random functions
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {I : Type*} [Fintype I] [IsProbabilityMeasure P]
variable {E Z : Type*} [MeasurableSpace E] {e : E → Z → ℝ}

theorem observed_independence {U : I → Ω → E}
    (hU : ∀ i, Measurable (U i)) (he : Measurable e)
    (hgen : Measurable[(inferInstance : MeasurableSpace (Z → ℝ)).comap e] (@id E))
    (hi : ∀ s : Finset (I × Z), iIndepFun (fun i ω => fun z : s => e (U i ω) z.val.2) P) :
    iIndepFun U P := by
  rw [iIndepFun_iff_map_fun_eq_pi_map (fun i => (hU i).aemeasurable)]
  refine evaluation_law_ext (productObservation_measurable I he)
    (productObservation_generates I hgen) ?_
  intro s
  let G := fun x : E => fun z : s => e x z.val.2
  have hG : Measurable G := .of_eval (fun z => (measurable_pi_apply z.val.2).comp he)
  let H := fun x : I → s → ℝ => fun z : s => x z.val.1 z
  have hH : Measurable H :=
    .of_eval (fun z => (measurable_pi_apply z).comp (measurable_pi_apply z.val.1))
  have hm : Measurable (fun x : I → E => fun i => G (x i)) :=
    .of_eval (fun i => hG.comp (measurable_pi_apply i))
  have hh := congrArg (Measure.map H) (observed_product hU hG (hi s))
  rw [Measure.map_map hH hm,Measure.map_map hH hm] at hh
  exact hh

end FPP3
