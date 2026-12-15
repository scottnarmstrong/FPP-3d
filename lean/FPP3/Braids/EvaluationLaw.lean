module

public import FPP3.Braids.EvaluationSigma
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite-dimensional laws determine the full law of an observed field
-/

public section

open MeasureTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {Z : Type*} {Q : Measure Ω} {e : Ω → Z → ℝ}

theorem evaluation_law_ext [IsFiniteMeasure P] (he : Measurable e)
    (hgen : Measurable[(inferInstance : MeasurableSpace (Z → ℝ)).comap e] (@id Ω))
    (h : ∀ s : Finset Z, P.map (fun ω => fun z : s => e ω z) =
      Q.map (fun ω => fun z : s => e ω z)) : P = Q := by
  let R := fun s : Finset Z => P.map (fun ω => fun z : s => e ω z)
  have hP : IsProjectiveLimit (P.map e) R := by
    intro s
    rw [Measure.map_map _ he]
    · rfl
    exact .of_eval (fun _ => measurable_pi_apply _)
  have hQ : IsProjectiveLimit (Q.map e) R := by
    intro s
    rw [Measure.map_map _ he]
    · exact (h s).symm
    exact .of_eval (fun _ => measurable_pi_apply _)
  exact observed_measure_ext he hgen (hP.unique hQ)

end FPP3
