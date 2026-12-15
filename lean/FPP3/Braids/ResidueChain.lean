module

public import FPP3.Braids.NestedWitness
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Finset.Sort
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A long subchain in one residue class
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


def indexResidue (S : Finset ℕ) (P k : ℕ) := S.filter fun i => i%P = k

theorem indexResidue_subset (S : Finset ℕ) (P k : ℕ) : indexResidue S P k ⊆ S :=
  Finset.filter_subset _ _

theorem indexResidue_mono (h : T ⊆ S) (P k : ℕ) : indexResidue T P k ⊆ indexResidue S P k :=
  Finset.filter_subset_filter _ h

theorem indexResidue_long (S : Finset ℕ) (hP : 0 < P) :
    ∃ k ∈ Finset.range P, S.card ≤ P * (indexResidue S P k).card := by
  let R := Finset.range P
  have hm : (↑S : Set ℕ).MapsTo (fun i => i%P) (↑R) :=
    fun i _ => Finset.mem_range.mpr (Nat.mod_lt i hP)
  have he : S.card = ∑ k ∈ R, (indexResidue S P k).card :=
    Finset.card_eq_sum_card_fiberwise hm
  obtain ⟨k,hk,h⟩ := R.exists_max_image (fun k => (indexResidue S P k).card)
    (Finset.nonempty_range_iff.mpr hP.ne')
  refine ⟨k,hk,he.trans_le ((Finset.sum_le_sum h).trans_eq ?_)⟩
  rw [Finset.sum_const,smul_eq_mul,Finset.card_range]

theorem indexResidue_spaced (ht : T ⊆ indexResidue S P k) :
    IndexChain S P T.sort := by
  have hh (i : ℕ) (hi : i ∈ T.sort) : i ∈ S ∧ i%P = k :=
    Finset.mem_filter.mp (ht (by simpa using hi))
  refine ⟨fun _ hi => (hh _ hi).1,List.pairwise_iff_get.mpr ?_⟩
  intro i j hij
  have hi := (hh _ (List.get_mem T.sort i)).2
  have hj := (hh _ (List.get_mem T.sort j)).2
  have hl := T.sortedLT_sort.strictMono_get hij
  have hd := (Nat.modEq_iff_dvd' hl.le).mp (hi.trans hj.symm)
  have hb := Nat.le_of_dvd (Nat.sub_pos_of_lt hl) hd
  omega

end FPP3
