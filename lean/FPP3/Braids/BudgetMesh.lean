module

public import FPP3.Braids.ExtendBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exhaustion of a rational interval by successive insertions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {e : ℕ → ℚ} {J : ℕ → Finset ℚ} {Γ : ℕ → BudgetPath}

def budgetMesh (F : Finset ℚ) (e : ℕ → ℚ) (j : ℕ) : Finset ℚ :=
  F ∪ (Finset.range j).image e

theorem budgetMesh_zero (F : Finset ℚ) (e : ℕ → ℚ) : budgetMesh F e 0 = F := by
  simp [budgetMesh]

theorem budgetMesh_succ (F : Finset ℚ) (e : ℕ → ℚ) (j : ℕ) :
    budgetMesh F e (j+1) = insert (e j) (budgetMesh F e j) := by
  ext i
  simp [budgetMesh,Finset.range_add_one]

theorem budgetMesh_mono (F : Finset ℚ) (e : ℕ → ℚ) :
    Monotone (budgetMesh F e) := by
  apply monotone_nat_of_le_succ
  intro j
  rw [budgetMesh_succ]
  exact Finset.subset_insert _ _

theorem budgetMesh_contains (e : ℕ → ℚ) (j : ℕ) : F ⊆ budgetMesh F e j :=
  Finset.subset_union_left

theorem rational_mesh (hst : s ≤ t) (F : Finset ℚ) :
    ∃ e : ℕ → ℚ, (∀ j, e j ∈ Icc s t) ∧
      ∀ r ∈ Icc s t, ∃ j, r ∈ budgetMesh F e j := by
  let : Nonempty (Icc s t) := ⟨⟨s,left_mem_Icc.mpr hst⟩⟩
  obtain ⟨e,he⟩ := exists_surjective_nat (Icc s t)
  refine ⟨fun j => e j,fun j => (e j).property,?_⟩
  intro r hr
  obtain ⟨j,hj⟩ := he ⟨r,hr⟩
  exact ⟨j+1,Finset.mem_union.mpr (Or.inr (Finset.mem_image.mpr
    ⟨j,Finset.mem_range.mpr (Nat.lt_succ_self _),congrArg Subtype.val hj⟩))⟩

end FPP3
