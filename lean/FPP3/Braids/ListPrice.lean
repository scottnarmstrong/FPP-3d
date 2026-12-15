module

public import FPP3.Braids.BlockScores
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From correction sums to kinetic and absolute price sums
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {k₀ k₁ k₂ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ}

noncomputable def listCost (M : ℝ) : ℝ := 64+40*listAllowance (1/32) M

theorem listCost_pos (hM : 0 ≤ M) : 0 < listCost M := by
  have hh := listAllowance_pos hM (1/32)
  unfold listCost
  positivity

theorem step_price_sum {D U K : ℝ} (hK : 0 ≤ K) (hU : 0 ≤ U) (h : K-U ≤ D) :
    K+|D| ≤ 2*D + 3*U := by
  rcases le_total 0 D with hd | hd
  · rw [abs_of_nonneg hd]
    linarith
  rw [abs_of_nonpos hd]
  linarith

theorem linear_list_sum {D K U V : Fin N → ℝ}
    (hM : 0 ≤ M) (hD : ∑ i, D i ≤ N)
    (hK : ∀ i, 0 ≤ K i) (hU : ∀ i, 0 ≤ U i) (h : ∀ i, K i-U i ≤ D i)
    (hV : ∀ i, V i / 16 - 1/2 ≤ K i)
    (hs : ∑ i, U i ≤ listAllowance (1/32) M * N + 1/32 * ∑ i, V i) :
    ∑ i, V i + ∑ i, (K i + |D i|) ≤ listCost M * N := by
  have he (i) : V i ≤ 16*D i + 16*U i + 8 := by linarith only [h i,hV i]
  have hh := Finset.sum_le_sum (s := Finset.univ) (fun i _ => he i)
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,
    Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at hh
  have hg := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => step_price_sum (hK i) (hU i) (h i))
  rw [Finset.sum_add_distrib (f := fun i => 2 * D i),← Finset.mul_sum,← Finset.mul_sum] at hg
  have hf := mul_nonneg (listAllowance_pos hM (1/32)).le (Nat.cast_nonneg N)
  unfold listCost
  linarith only [hh,hg,hs,hD,hf,Nat.cast_nonneg (α := ℝ) N]

noncomputable def blockKinetic (τ : ℕ → ℚ) (w : RationalTrajectory) (j : Fin N) : ℝ :=
  kinetic ((τ (j.val+1):ℝ)-τ j.val) (w (τ j.val)) (w (τ (j.val+1)))

def BlockPrices (X : RationalField) (τ : ℕ → ℚ) (w : RationalTrajectory) (D : Fin N → ℝ) : Prop :=
  (∀ j, linkCost X w (τ j.val) (τ (j.val+1)) ≤ D j) ∧ ∑ j, D j ≤ N

theorem block_price_lower {D : Fin N → ℝ}
    (hτ : TimedBlocks τ N) (h : PathLabels τ w k₀ ℓ) (hp : BlockPrices X τ w D) (j : Fin N) :
    blockKinetic τ w j - blockMaximum hτ.1 k₀ j ℓ X ≤ D j := by
  have ht := hτ.1 (Nat.lt_succ_self j.val)
  have he := (abs_le.mp (le_cellMaximum (blockSlice hτ.1 j) X
    (labelCube_radius zero_le_one (h _ j.isLt.le))
    (labelCube_radius zero_le_one (h _ j.isLt)))).1
  have hh := hp.1 j
  rw [linkCost_strict _ _ ht] at hh
  change -blockMaximum hτ.1 k₀ j ℓ X ≤
    X (rationalStep _ _ ht) (w (τ j.val),w (τ (j.val+1))) - blockKinetic τ w j at he
  linarith only [he,hh]

end FPP3
