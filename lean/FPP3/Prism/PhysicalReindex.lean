module

public import FPP3.Prism.PhysicalOverlap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounding a finite array by a rectangle of physical indices
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open Finset
variable {ι : Type*} [Fintype ι] {C : ι → Pt 2} {t a b c r h n β : ℝ} {m j k v : ℕ}
variable {u : ℕ}

theorem sum_physicalIndices (n : ℝ) (J : ℕ) {F : ℕ → ℕ → ℝ} (hf : ∀ v k, 0 ≤ F v k) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ range (J+1), F (physicalIndex n j k) k) ≤
      ∑ v ∈ physicalIndices n J, ∑ k ∈ range (scaleCount n+1), F v k := by
  classical
  rw [Finset.sum_comm (s := physicalIndices n J)]
  have he : exposureLevels n ⊆ range (scaleCount n+1) := by
    intro k hk
    have hh := (mem_exposureLevels.mp hk).2
    exact Finset.mem_range.mpr (by omega)
  refine le_trans ?_ (Finset.sum_le_sum_of_subset_of_nonneg he fun k _ _ =>
    Finset.sum_nonneg fun v _ => hf v k)
  refine Finset.sum_le_sum fun k hk => ?_
  have hi : (range (J+1)).image (fun j => physicalIndex n j k) ⊆ physicalIndices n J := by
    intro v hv
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hv
    exact physicalIndex_mem hk (Nat.le_of_lt_succ (Finset.mem_range.mp hj))
  rw [← Finset.sum_image (f := fun v => F v k) (physicalIndex_inj n k).injOn]
  exact Finset.sum_le_sum_of_subset_of_nonneg hi (fun v _ _ => hf v k)

theorem physicalIndices_card (hj : j ≤ scaleCount n) :
    ((physicalIndices n j).card:ℝ) ≤ 2*((scaleCount n:ℝ)+1) := by
  rw [physicalIndices,Finset.card_range]
  exact_mod_cast (show scaleCount n+j+1 ≤ 2*(scaleCount n+1) by omega)

end FPP3
