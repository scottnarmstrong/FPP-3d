module

public import FPP3.Braids.PartitionBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The field equals the least rational path action
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}

theorem actionLe_of_budget (h : HasBudget X w S s t c) : ActionLe X w S s t c := by
  obtain ⟨p,hp,h⟩ := h
  exact fun _ hL => (partitionCost_budget hL h).trans hp

theorem actionLe_link (h : ActionLe X w S s t c)
    (hs : s ∈ S) (ht : t ∈ S) (hst : s < t) :
    X (rationalStep s t hst) (w s,w t) ≤ c := by
  have hh := h _ (partition_single hs ht hst)
  rwa [partitionCost_single,linkCost_strict X w hst] at hh

theorem rational_action_min (hX : RationalComposes X) (hst : s < t)
    (x y : BraidSpace) (c : ℝ) :
    X (rationalStep s t hst) (x,y) ≤ c ↔
      ∃ w, w s = x ∧ w t = y ∧ ActionLe X w (Icc s t) s t c := by
  constructor
  · intro h
    obtain ⟨γ,h₀,h₁,hγ⟩ := rational_geodesic hX s t hst x y
    refine ⟨fun i => (γ i).1,by simp [h₀],by simp [h₁],?_⟩
    exact actionLe_of_budget ⟨fun i => (γ i).2,by simpa only [h₀,h₁,sub_zero] using h,
      geodesic_fitsBudget hγ⟩
  · rintro ⟨w,rfl,rfl,h⟩
    exact actionLe_link h (left_mem_Icc.mpr hst.le) (right_mem_Icc.mpr hst.le) hst

end FPP3
