module

public import FPP3.Braids.ExactBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Optimality on every rational subinterval
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}

def RationalGeodesic (X : RationalField) (γ : BudgetPath) (s t : ℚ) : Prop :=
  ∀ l ∈ Icc s t, ∀ m ∈ Icc s t, ∀ hlm : l < m, ExactStep X hlm (γ l) (γ m)

theorem exact_substeps (hX : RationalComposes X) {hst : s < t}
    (h : FitsBudget X γ (Icc s t)) (he : ExactStep X hst (γ s) (γ t)) :
    RationalGeodesic X γ s t := by
  intro l hl m hm hlm
  have hs : s ∈ Icc s t := left_mem_Icc.mpr hst.le
  have ht : t ∈ Icc s t := right_mem_Icc.mpr hst.le
  have hsm := hl.1.trans_lt hlm
  have he' : ExactStep X hsm (γ s) (γ m) := by
    rcases hm.2.eq_or_lt with hh|hh
    · subst m; exact he
    · exact (exact_step_split hX (h _ hs _ hm hsm) (h _ hm _ ht hh) he).1
  rcases hl.1.eq_or_lt with hh|hh
  · subst l; exact he'
  · exact (exact_step_split hX (h _ hs _ hl hh) (h _ hl _ hm hlm) he').2

theorem geodesic_fitsBudget (h : RationalGeodesic X γ s t) :
    FitsBudget X γ (Icc s t) :=
  fun l hl m hm hlm => (show _ = _ from h l hl m hm hlm).le

end FPP3
