module

public import FPP3.Braids.ResidueChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The number of candidate sublists in a fixed residue class
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace Classical

namespace FPP3

variable {Ω ι κ : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {m n i j k N P : ℕ} {S T : Finset ℕ} {L : List ℕ}
variable {C D A B K ξ α β γ δ : ℝ} {G : Finset ι} {y z : κ} {E : Set Ω}
variable {F : ℕ → κ → MeasurableSpace Ω} {f : ℕ → ι → κ}
variable {J : ℕ → κ → ℕ → κ → Set Ω} {H : ℕ → κ → Set Ω} {V : ι → Set Ω}


theorem indexResidue_card (hS : ∀ i ∈ S, i ≤ n) (P k : ℕ) :
    (indexResidue S P k).card ≤ n/P+1 := by
  let f (i : ℕ) := i/P
  have hm : (↑(indexResidue S P k) : Set ℕ).MapsTo f (↑(Finset.range (n/P+1))) := by
    intro i hi
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le
      (Nat.div_le_div_right (hS i (indexResidue_subset S P k hi))))
  have he (i : ℕ) (hi : i ∈ indexResidue S P k) : k+P*f i = i := by
    rw [← (Finset.mem_filter.mp hi).2]
    exact Nat.mod_add_div _ _
  have hinj : Set.InjOn f (↑(indexResidue S P k)) := by
    intro i hi j hj hij
    exact (he i hi).symm.trans ((congrArg (fun q => k+P*q) hij).trans (he j hj))
  exact (Finset.card_le_card_of_injOn f hm hinj).trans_eq (Finset.card_range _)

noncomputable def longSubsets (S : Finset ℕ) (P k n : ℕ) (α : ℝ) :=
  (indexResidue S P k).powerset.filter fun T => α*(n:ℝ) ≤ (P:ℝ)*T.card

theorem longSubsets_card (hS : ∀ i ∈ S, i ≤ n) (P k : ℕ) (α : ℝ) :
    (longSubsets S P k n α).card ≤ 2^(n/P+1) := by
  refine (Finset.card_filter_le _ _).trans ?_
  rw [Finset.card_powerset]
  exact Nat.pow_le_pow_right (by decide) (indexResidue_card hS P k)

theorem longSubsets_data (hT : T ∈ longSubsets S P k n α) (hα : 0 < α) (hn : 0 < n) :
    IndexChain S P T.sort ∧ T.sort ≠ [] ∧ α*(n:ℝ) ≤ (P:ℝ)*T.sort.length := by
  obtain ⟨ht,hh⟩ := Finset.mem_filter.mp hT
  rw [← Finset.length_sort (r:=(· ≤ ·))] at hh
  refine ⟨indexResidue_spaced (Finset.mem_powerset.mp ht),?_,hh⟩
  intro he
  rw [he,List.length_nil,Nat.cast_zero,mul_zero] at hh
  exact (not_le_of_gt (by positivity)) hh

end FPP3
