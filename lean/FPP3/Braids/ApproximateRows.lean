module

public import FPP3.Braids.IndependentLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An independent approximation in each observation coordinate
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {I : Type*} [Fintype I] [IsProbabilityMeasure P]
variable {J : Type*} [Fintype J] {A : Type*} [TopologicalSpace A] [MeasurableSpace A] [BorelSpace A]
    {ν : Measure A} [IsProbabilityMeasure ν]
variable {X : ℕ → Ω → A}

theorem independent_rows_of_close {V : I → A → J → ℝ} {Y : ℕ → I → Ω → J → ℝ}
    (hν : TendstoInDistribution X atTop id (fun _ => P) ν)
    (hV : ∀ i z, Continuous (fun x => V i x z))
    (hY : ∀ j i, Measurable (Y j i))
    (hi : ∀ j, iIndepFun (Y j) P)
    (h : ∀ i z, TendstoInMeasure P (fun j ω => Y j i ω z - V i (X j ω) z)
      atTop (fun _ => 0)) : iIndepFun V ν := by
  let G := fun x : A => fun r : I × J => V r.1 x r.2
  let T := fun j ω => fun r : I × J => Y j r.1 ω r.2
  let H := fun x : I × J → ℝ => fun i z => x (i,z)
  have hc : Continuous G := continuous_pi fun r => hV r.1 r.2
  have hc' : Continuous H :=
    continuous_pi fun i => continuous_pi fun z => continuous_apply (i,z)
  have hm (j : ℕ) : Measurable (T j) :=
    .of_eval (fun r => (measurable_pi_apply r.2).comp (hY j r.1))
  have hd : TendstoInMeasure P (T - (fun j => G ∘ X j)) atTop 0 :=
    finite_probability_zero (fun r => h r.1 r.2)
  have hl := tendstoInDistribution_of_tendstoInMeasure_sub T G (hν.continuous_comp hc) hd
    (fun j => (hm j).aemeasurable)
  exact independent_limit (hl.continuous_comp hc') hi

end FPP3
