module

public import FPP3.Braids.ProductObservation
public import Mathlib.Probability.Independence.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Product laws after observation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {I : Type*} [Fintype I] [IsProbabilityMeasure P]
variable {E Z : Type*} [MeasurableSpace E] {e : E → Z → ℝ}

theorem observed_product {F : Type*} [MeasurableSpace F]
    {U : I → Ω → E} {G : E → F} (hU : ∀ i, Measurable (U i)) (hG : Measurable G)
    (hi : iIndepFun (fun i => G ∘ U i) P) :
    (P.map (fun ω i => U i ω)).map (fun x i => G (x i)) =
      (Measure.pi (fun i => P.map (U i))).map (fun x i => G (x i)) := by
  have hm : Measurable (fun x : I → E => fun i => G (x i)) :=
    .of_eval (fun i => hG.comp (measurable_pi_apply i))
  rw [Measure.map_map hm (.of_eval hU),
    Measure.pi_map_pi (fun i => (hG.aemeasurable (μ := P.map (U i))))]
  have hh := hi.map_fun_eq_pi_map (fun i => (hG.comp (hU i)).aemeasurable)
  simp_rw [Measure.map_map hG (hU _)]
  exact hh

end FPP3
