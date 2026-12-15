module

public import FPP3.Braids.ResidueEntropy
public import FPP3.Braids.ChainCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Covering all site witnesses by the deterministic catalog of sublists
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace Classical

namespace FPP3

variable {Ω ι κ : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
variable {m n i j k N P : ℕ} {S T : Finset ℕ} {L : List ℕ}
variable {C D A B K ξ α β γ δ : ℝ} {G : Finset ι} {y z : κ} {E : Set Ω}
variable {F : ℕ → κ → MeasurableSpace Ω} {f : ℕ → ι → κ}
variable {J : ℕ → κ → ℕ → κ → Set Ω} {H : ℕ → κ → Set Ω} {V : ι → Set Ω}


def residueEvent {Ω ι κ : Type*} (f : ℕ → ι → κ) (H : ℕ → κ → Set Ω)
    (J : ℕ → κ → ℕ → κ → Set Ω) (V : ι → Set Ω)
    (S : Finset ℕ) (P k n : ℕ) (α : ℝ) (o : ι) : Set Ω :=
  ⋃ T ∈ longSubsets S P k n α, chainEvent f H J V T.sort o

def sublistEvent {Ω ι κ : Type*} (f : ℕ → ι → κ) (H : ℕ → κ → Set Ω)
    (J : ℕ → κ → ℕ → κ → Set Ω) (V : ι → Set Ω)
    (S : Finset ℕ) (P n : ℕ) (α : ℝ) (o : ι) : Set Ω :=
  ⋃ k ∈ Finset.range P, residueEvent f H J V S P k n α o

omit [MeasurableSpace Ω] in
theorem ChainWitness.sublist {o : ι} {ω : Ω}
    (h : ChainWitness f H J V P T o ω) (ht : T ⊆ S)
    (hP : 0 < P) (hα : α*(n:ℝ) ≤ T.card) :
    ω ∈ sublistEvent f H J V S P n α o := by
  obtain ⟨k,hk,hl⟩ := indexResidue_long T hP
  have hh : indexResidue T P k ∈ longSubsets S P k n α := by
    refine Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (indexResidue_mono ht P k),?_⟩
    exact hα.trans (by exact_mod_cast hl)
  exact mem_iUnion₂_of_mem hk (mem_iUnion₂_of_mem hh
    (h.event (indexResidue_spaced (k:=k) (fun _ hi => hi))))

theorem count_catalog {σ : Type*} {R : Finset σ} {W : σ → ι → Set Ω}
    (h : ∀ i ∈ R, ∑ o ∈ G, μ.real (W i o) ≤ C) :
    ∑ o ∈ G, μ.real (⋃ i ∈ R, W i o) ≤ (R.card:ℝ)*C := by
  refine (Finset.sum_le_sum (fun o _ => measureReal_biUnion_finset_le R (fun i => W i o))).trans ?_
  rw [Finset.sum_comm]
  exact (Finset.sum_le_sum h).trans_eq (by rw [Finset.sum_const,nsmul_eq_mul])

end FPP3
