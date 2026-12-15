module

public import FPP3.Braids.BudgetPath
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two neighboring points of a finite rational mesh
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}

theorem insertion_gap (hs : s ∈ F) (ht : t ∈ F) (hm : m ∈ Ioo s t) :
    ∃ l ∈ F, ∃ n ∈ F, l < m ∧ m < n ∧
      (∀ s ∈ F, s < m → s ≤ l) ∧ (∀ s ∈ F, m < s → n ≤ s) := by
  let L := F.filter (fun r => r < m)
  let R := F.filter (fun r => m < r)
  have hL : L.Nonempty := ⟨s,Finset.mem_filter.mpr ⟨hs,hm.1⟩⟩
  have hR : R.Nonempty := ⟨t,Finset.mem_filter.mpr ⟨ht,hm.2⟩⟩
  obtain ⟨hl,hlm⟩ := Finset.mem_filter.mp (L.max'_mem hL)
  obtain ⟨hn,hmn⟩ := Finset.mem_filter.mp (R.min'_mem hR)
  refine ⟨_,hl,_,hn,hlm,hmn,fun r hr hrm => ?_,fun r hr hmr => ?_⟩
  · exact L.le_max' r (Finset.mem_filter.mpr ⟨hr,hrm⟩)
  · exact R.min'_le r (Finset.mem_filter.mpr ⟨hr,hmr⟩)

end FPP3
