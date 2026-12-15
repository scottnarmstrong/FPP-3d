module

public import FPP3.Braids.ListPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Distributing finite action over the blocks of a path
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
variable {D₀ : Fin N → ℝ} {p₀ : ℚ → ℝ}

theorem TimedBlocks.kinetic_nonneg (hτ : TimedBlocks τ N) (w : RationalTrajectory)
    (j : Fin N) : 0 ≤ blockKinetic τ w j :=
  FPP3.kinetic_nonneg (zero_lt_one.trans_le (hτ.2 j.val j.isLt).1) _ _

theorem block_price_sum (hτ : TimedBlocks τ N)
    (hM : 0 ≤ M) (hc : BlockControl hτ.1 N k₀ M X)
    (h : PathLabels τ w k₀ ℓ) (hp : BlockPrices X τ w D₀) :
    labelEnergy ℓ + ∑ j, (blockKinetic τ w j + |D₀ j|) ≤ listCost M * N := by
  refine linear_list_sum hM hp.2 (hτ.kinetic_nonneg w)
    (fun j => cellMaximum_nonneg _ _ _ zero_le_one X)
    (block_price_lower hτ h hp)
    (fun j => h.kinetic j (zero_lt_one.trans_le (hτ.2 j.val j.isLt).1)
      (hτ.2 j.val j.isLt).2) (hc ℓ)

def BlockActions (X : RationalField) (τ : ℕ → ℚ) (w : RationalTrajectory) (D : Fin N → ℝ) : Prop :=
  (∀ j, ActionLe X w (Icc (τ j.val) (τ (j.val+1))) (τ j.val) (τ (j.val+1)) (D j)) ∧
  ∑ j, D j ≤ N

theorem BlockActions.prices (h : BlockActions X τ w D₀) (hτ : StrictMono τ) :
    BlockPrices X τ w D₀ := by
  refine ⟨?_,h.2⟩
  intro j
  have he := hτ (Nat.lt_succ_self j.val)
  rw [linkCost_strict _ _ he]
  exact actionLe_link (h.1 j) (left_mem_Icc.mpr he.le) (right_mem_Icc.mpr he.le) he

theorem block_actions (hτ : StrictMono τ)
    (hw : ActionLe X w (Icc (τ 0) (τ N)) (τ 0) (τ N) D) (hD : D ≤ N) :
    ∃ V : Fin N → ℝ, BlockActions X τ w V ∧ ∑ j, V j ≤ D := by
  have he := hτ.monotone (Nat.zero_le N)
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff he).mp hw
  let V (j : Fin N) := p (τ (j.val+1))-p (τ j.val)
  have hh : ∑ j, V j ≤ D := (prefix_sum (fun n => p (τ n)) N).trans_le hp
  refine ⟨V,⟨?_,hh.trans hD⟩,hh⟩
  intro j
  have hl := hτ.monotone (Nat.zero_le j.val)
  have hr := hτ.monotone (show j.val+1 ≤ N from j.isLt)
  exact actionLe_of_budget ⟨p,le_rfl,fitsBudget_mono hp' (Icc_subset_Icc hl hr)⟩

theorem block_action_sum (hτ : TimedBlocks τ N)
    (hM : 0 ≤ M) (hc : BlockControl hτ.1 N k₀ M X)
    (h : PathLabels τ w k₀ ℓ) (hp : BlockActions X τ w D₀) :
    labelEnergy ℓ ≤ listCost M * N ∧
    ∑ j, (blockKinetic τ w j + |D₀ j|) ≤ listCost M * N := by
  have hh := block_price_sum hτ hM hc h (hp.prices hτ.1)
  have he := Finset.sum_nonneg (s := Finset.univ)
    (fun j _ => add_nonneg (hτ.kinetic_nonneg w j) (abs_nonneg (D₀ j)))
  exact ⟨(le_add_of_nonneg_right he).trans hh,
    (le_add_of_nonneg_left (labelEnergy_nonneg _)).trans hh⟩

end FPP3
