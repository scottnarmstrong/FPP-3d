module

public import FPP3.Braids.PathLabels
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform control of the correction sum along every list of blocks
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

def TimedBlocks (τ : ℕ → ℚ) (N : ℕ) : Prop :=
  StrictMono τ ∧ ∀ j < N, (τ (j+1):ℝ)-τ j ∈ Icc 1 4

def blockSlice (hτ : StrictMono τ) (j : Fin N) : RationalStep :=
  rationalStep _ _ (hτ (Nat.lt_succ_self j.val))

theorem TimedBlocks.duration (h : TimedBlocks τ N) (j : Fin N) :
    stepSize (blockSlice h.1 j) ∈ Icc 1 4 :=
  h.2 _ j.isLt

noncomputable def blockMaximum (hτ : StrictMono τ) (k₀ : BraidLabel) (j : Fin N)
    (ℓ : Fin N → BraidLabel) : RationalField → ℝ :=
  cellMaximum (blockSlice hτ j) (labelPosition 1 (nodeLabel k₀ ℓ j.val))
    (labelPosition 1 (nodeLabel k₀ ℓ (j.val+1))) 1

theorem blockMaximum_measurable (hτ : StrictMono τ) (k₀ : BraidLabel)
    (j : Fin N) (ℓ : Fin N → BraidLabel) :
    Measurable (blockMaximum hτ k₀ j ℓ) :=
  (cellMaximum_continuous _ _ _ _).measurable

theorem blockMaximum_restrict (hτ : StrictMono τ) (k₀ : BraidLabel) (j : Fin N)
    (ℓ : Fin N → BraidLabel) (X : RationalField) :
    blockMaximum hτ k₀ j ℓ (timeRows τ N X j) = blockMaximum hτ k₀ j ℓ X := by
  unfold blockMaximum cellMaximum rationalCorrection timeRows
  rw [restrictRational_eq (a := (τ j.val:ℝ)) (b := (τ (j.val+1):ℝ))
    (i := blockSlice hτ j) le_rfl le_rfl]

theorem block_moments (hν : ScaledModel ν ρ)
    (h : UniformCellBound ρ 1 4 1 1 M) (hτ : TimedBlocks τ N) (k₀ : BraidLabel) :
    ListMoments (ν : Measure RationalField) (fun j X => timeRows τ N X j)
      (blockMaximum hτ.1 k₀) M := by
  intro j ℓ
  refine ⟨blockMaximum_measurable _ _ _ _,?_⟩
  have he := h ν hν _ (hτ.duration j) (labelPosition 1 (nodeLabel k₀ ℓ j.val))
    (labelPosition 1 (nodeLabel k₀ ℓ (j.val+1)))
  simp_rw [blockMaximum_restrict]
  have hh (X : RationalField) : exp (blockMaximum hτ.1 k₀ j ℓ X) =
      expCell (blockSlice hτ.1 j) (labelPosition 1 (nodeLabel k₀ ℓ j.val))
        (labelPosition 1 (nodeLabel k₀ ℓ (j.val+1))) 1 1 X := by rw [expCell,one_mul]; rfl
  simp_rw [hh]
  exact he

def BlockControl (hτ : StrictMono τ) (N : ℕ) (k₀ : BraidLabel) (M : ℝ) (X : RationalField) : Prop :=
  ∀ ℓ : Fin N → BraidLabel, ∑ j, blockMaximum hτ k₀ j ℓ X ≤
    listAllowance (1/32) M * N + 1/32*labelEnergy ℓ

theorem block_control_tail (hν : ScaledModel ν ρ) (hM : 0 ≤ M)
    (h : UniformCellBound ρ 1 4 1 1 M) (hτ : TimedBlocks τ N) (k₀ : BraidLabel) :
    (ν : Measure RationalField).real {X | ¬ BlockControl hτ.1 N k₀ M X} ≤ exp (-(N:ℝ)) := by
  have hi := hν.2.2.2.1 (Fin N) (fun j => (τ j.val:ℝ)) (fun j => (τ (j.val+1):ℝ))
    (row_intervals_disjoint hτ.1 N)
  have he := list_scores (fun _ => (restrictRational_continuous _ _).measurable) hi
    (by norm_num : (0:ℝ)<1/32) hM (block_moments hν h hτ k₀)
  change (ν : Measure RationalField).real {X | ¬ ListScores (fun j X => timeRows τ N X j)
    (blockMaximum hτ.1 k₀) (1/32) M X} ≤ _ at he
  simpa only [ListScores,BlockControl,blockMaximum_restrict] using he

end FPP3
