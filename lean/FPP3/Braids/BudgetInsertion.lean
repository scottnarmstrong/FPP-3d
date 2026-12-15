module

public import FPP3.Braids.InsertionGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Inserting a new position and budget without moving any prescribed node
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}

theorem budget_insertion (hX : RationalComposes X) (h : FitsBudget X γ S)
    (hl : l ∈ S) (hn : n ∈ S) (hlm : l < m) (hmn : m < n)
    (hL : ∀ s ∈ S, s < m → s ≤ l) (hR : ∀ s ∈ S, m < s → n ≤ s) :
    ∃ δ, S.EqOn γ δ ∧ FitsBudget X δ (insert m S) := by
  by_cases hm : m ∈ S
  · rw [insert_eq_of_mem hm]
    exact ⟨γ,fun _ _ => rfl,h⟩
  obtain ⟨q,hq₁,hq₂⟩ := budget_step_split hX hlm hmn
    (h l hl n hn (hlm.trans hmn))
  let δ := Function.update γ m q
  have he : S.EqOn γ δ := by
    intro i hi
    have him : i ≠ m := fun e => hm (e ▸ hi)
    exact (Function.update_of_ne him q γ).symm
  have hq : δ m = q := Function.update_self _ _ _
  refine ⟨δ,he,?_⟩
  intro i hi j hj hij
  rcases hi with rfl|hi
  · rcases hj with rfl|hj
    · exact (lt_irrefl _ hij).elim
    · rw [hq,← he hj]
      exact fitsBudget_right hX h hn hj (hR _ hj hij) hmn hq₂
  · rcases hj with rfl|hj
    · rw [← he hi,hq]
      exact fitsBudget_left hX h hl hi (hL _ hi hij) hlm hq₁
    · rw [← he hi,← he hj]
      exact h _ hi _ hj hij

end FPP3
