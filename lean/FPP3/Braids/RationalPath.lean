module

public import FPP3.Braids.BudgetCompletion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every feasible step admits a path realizing its budget on the rational interval
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {e : ℕ → ℚ} {J : ℕ → Finset ℚ} {Γ : ℕ → BudgetPath}

theorem rational_budget_path (hX : RationalComposes X) {hst : s < t}
    (h : BudgetStep X hst p q) :
    ∃ γ, γ s = p ∧ γ t = q ∧ FitsBudget X γ (Icc s t) := by
  let γ : BudgetPath := fun i => if i = s then p else q
  have hs : γ s = p := by simp [γ]
  have ht : γ t = q := by simp [γ,hst.ne']
  let F : Finset ℚ := {s,t}
  have hs' : s ∈ F := by simp [F]
  have ht' : t ∈ F := by simp [F]
  have hγ : FitsBudget X γ F := by
    intro l hl m hm hlm
    simp only [F,Finset.mem_coe,Finset.mem_insert,Finset.mem_singleton] at hl hm
    rcases hl with rfl|rfl <;> rcases hm with rfl|rfl
    · exact (lt_irrefl _ hlm).elim
    · rw [hs,ht]
      exact h
    · exact (hst.not_ge hlm.le).elim
    · exact (lt_irrefl _ hlm).elim
  obtain ⟨δ,he,hδ⟩ := budget_completion hX hγ hs' ht' hst.le
  exact ⟨δ,(he hs').symm.trans hs,(he ht').symm.trans ht,hδ⟩

end FPP3
