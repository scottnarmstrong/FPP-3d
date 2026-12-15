module

public import FPP3.Braids.FiniteProbability
public import Mathlib.Dynamics.Ergodic.MeasurePreserving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equality of limiting finite-dimensional laws after small perturbations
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

theorem distribution_after_change (hX : ∀ j, Measurable (X j))
    (hν : TendstoInDistribution X atTop id (fun _ => P) ν)
    (hg : ∀ j, MeasurePreserving (g j) P P) :
    TendstoInDistribution (fun j => X j ∘ g j) atTop id (fun _ => P) ν := by
  refine ⟨fun j => ((hX j).comp (hg j).measurable).aemeasurable,measurable_id.aemeasurable,?_⟩
  refine hν.tendsto.congr (fun j => ?_)
  apply Subtype.ext
  change P.map (X j) = P.map (X j ∘ g j)
  rw [← Measure.map_map (hX j) (hg j).measurable,(hg j).map_eq]

theorem law_perturbation (hX : ∀ j, Measurable (X j))
    (hν : TendstoInDistribution X atTop id (fun _ => P) ν)
    (hg : ∀ j, MeasurePreserving (g j) P P)
    (hU : Continuous U) (hV : Continuous V)
    (h : ∀ i, TendstoInMeasure P (fun j ω => U (X j (g j ω)) i - V (X j ω) i)
      atTop (fun _ => 0)) : ν.map U = ν.map V := by
  let Y := fun j => U ∘ (X j ∘ g j)
  have he : TendstoInDistribution Y atTop U (fun _ => P) ν :=
    (distribution_after_change hX hν hg).continuous_comp hU
  have hh : TendstoInDistribution (fun j => V ∘ X j) atTop V (fun _ => P) ν :=
    hν.continuous_comp hV
  have hm : TendstoInMeasure P (Y - (fun j => V ∘ X j)) atTop 0 :=
    finite_probability_zero h
  exact tendstoInDistribution_unique Y he
    (tendstoInDistribution_of_tendstoInMeasure_sub Y V hh hm he.forall_aemeasurable)

end FPP3
