module

public import IsotropicVariance.Paper.Proofs.Profiles.PenalizedExp
public import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing weights over injectively encoded label paths
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}

abbrev BraidLabel := Fin 2 → ℤ

theorem increment_sum {m : BraidLabel → ℝ} (hm : ∀ a, 0 ≤ m a) (hs : Summable m)
    (S : Finset (Fin N → BraidLabel)) :
    ∑ k ∈ S, ∏ i : Fin N, m (increments k i) ≤ (∑' a, m a) ^ N := by
  classical
  let T := S.image increments
  let A := T.biUnion fun d => Finset.univ.image d
  let B := Fintype.piFinset (fun _ : Fin N => A)
  have hsub : T ⊆ B := by
    intro k hk
    rw [Fintype.mem_piFinset]
    exact fun i => Finset.mem_biUnion.mpr
      ⟨k,hk,Finset.mem_image_of_mem _ (Finset.mem_univ i)⟩
  let g := fun k : Fin N → BraidLabel => ∏ i, m (k i)
  have hg (k : Fin N → BraidLabel) : 0 ≤ g k := Finset.prod_nonneg (fun _ _ => hm _)
  have he : ∑ k ∈ B, g k = ∏ _i : Fin N, ∑ a ∈ A, m a :=
    (Finset.prod_univ_sum (fun _ => A) (fun _ a => m a)).symm
  change ∑ k ∈ S, g (increments k) ≤ _
  rw [← Finset.sum_image fun x _ y _ hxy => increments_injective hxy]
  refine (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun k _ _ => hg k)).trans ?_
  rw [he,Finset.prod_const,Finset.card_univ,Fintype.card_fin]
  exact pow_le_pow_left₀ (Finset.sum_nonneg fun _ _ => hm _)
    (hs.sum_le_tsum A (fun _ _ => hm _)) N

end FPP3
