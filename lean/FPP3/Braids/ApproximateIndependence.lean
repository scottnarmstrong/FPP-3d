module

public import FPP3.Braids.ApproximateRows
public import FPP3.Braids.ObservedIndependence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independence of limiting fields from independent approximations to observations
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {I : Type*} [Fintype I] [IsProbabilityMeasure P]
variable {E Z : Type*} [MeasurableSpace E] {e : E → Z → ℝ} {A : Type*} [TopologicalSpace A] [MeasurableSpace A] [BorelSpace A]
    {ν : Measure A} [IsProbabilityMeasure ν]
variable {X : ℕ → Ω → A}

theorem observed_limit_independent {U : I → A → E} {Y : ℕ → I → Ω → Z → ℝ}
    (hν : TendstoInDistribution X atTop id (fun _ => P) ν)
    (hU : ∀ i, Measurable (U i)) (he : Measurable e)
    (hgen : Measurable[(inferInstance : MeasurableSpace (Z → ℝ)).comap e] (@id E))
    (hc : ∀ i z, Continuous (fun x => e (U i x) z))
    (hY : ∀ j i, Measurable (Y j i))
    (hi : ∀ j, iIndepFun (Y j) P)
    (h : ∀ i z, TendstoInMeasure P (fun j ω => Y j i ω z - e (U i (X j ω)) z)
      atTop (fun _ => 0)) : iIndepFun U ν := by
  refine observed_independence hU he hgen ?_
  intro s
  let G := fun x : Z → ℝ => fun z : s => x z.val.2
  have hm : Measurable G := .of_eval (fun z => measurable_pi_apply z.val.2)
  exact independent_rows_of_close (Y := fun j i => G ∘ Y j i) hν (fun i z => hc i z.val.2)
    (fun j i => hm.comp (hY j i)) (fun j => (hi j).comp (fun _ => G) (fun _ => hm))
    (fun i z => h i z.val.2)

end FPP3
