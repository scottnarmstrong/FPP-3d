module

public import FPP3.Braids.LawPerturbation
public import FPP3.Braids.EvaluationLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A symmetry principle for limits of observed random fields
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {I : Type*} [Fintype I] [IsProbabilityMeasure P]
variable {E : Type*} [TopologicalSpace E] [MeasurableSpace E] [BorelSpace E]
variable {ν : Measure E} [IsProbabilityMeasure ν] {X : ℕ → Ω → E}
    {g : ℕ → Ω → Ω} {U V : E → I → ℝ}
variable {S : E → E} {Z : Type*} {e : E → Z → ℝ}

theorem limiting_symmetry (hX : ∀ j, Measurable (X j))
    (hν : TendstoInDistribution X atTop id (fun _ => P) ν)
    (hg : ∀ j, MeasurePreserving (g j) P P)
    (hS : Continuous S) (he : ∀ z, Continuous (fun x => e x z))
    (hgen : Measurable[(inferInstance : MeasurableSpace (Z → ℝ)).comap e] (@id E))
    (h : ∀ z, TendstoInMeasure P (fun j ω => e (S (X j (g j ω))) z - e (X j ω) z)
      atTop (fun _ => 0)) : MeasurePreserving S ν ν := by
  have hm : Measurable e := .of_eval (fun z => (he z).measurable)
  refine ⟨hS.measurable,evaluation_law_ext hm hgen ?_⟩
  intro s
  rw [Measure.map_map (finite_observation_measurable hm s) hS.measurable]
  have hc : Continuous (fun x => fun z : s => e x z) :=
    continuous_pi (fun z => he z)
  exact law_perturbation hX hν hg (hc.comp hS) hc (fun z => h z)

end FPP3
