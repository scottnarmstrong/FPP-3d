module

public import FPP3.Braids.ManySteps
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Step tests at the starting cube of every admissible path block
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
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y₀ : Fin N → Ω → E}
    {A₀ : Fin N → BraidLabel → Set E} {X₀ : Ω → RationalField}

def testsAtLabels (A : Fin N → BraidLabel → Set E) (k₀ : BraidLabel)
    (j : Fin N) (ℓ : Fin N → BraidLabel) : Set E :=
  A j (nodeLabel k₀ ℓ j.val)

def PathTests (Y : Fin N → Ω → E) (A : Fin N → BraidLabel → Set E)
    (X : Ω → RationalField) (τ : ℕ → ℚ) (k₀ : BraidLabel) (M ε : ℝ) (ω : Ω) : Prop :=
  ∀ (w : RationalTrajectory) (ℓ : Fin N → BraidLabel), PathLabels τ w k₀ ℓ →
    ∀ D : Fin N → ℝ, BlockActions (X ω) τ w D →
      ManySteps (ε+ε) (fun j => CheapBlock τ w D (listCost M/ε) j ∧
        Y j ω ∉ A j (nodeLabel k₀ ℓ j.val))

omit [MeasurableSpace Ω] [MeasurableSpace E] in
theorem path_tests_of_few (hτ : TimedBlocks τ N) (hM : 0 ≤ M) (hε : 0 < ε)
    {ω : Ω} (hc : BlockControl hτ.1 N k₀ M (X₀ ω))
    (hf : FewFailures Y₀ (testsAtLabels A₀ k₀) (listCost M) ε ω) :
    PathTests Y₀ A₀ X₀ τ k₀ M ε ω := by
  intro w ℓ h D hp
  refine (cheap_blocks hτ hM hc h hp hε).and ?_
  intro J hJ
  exact hf ℓ (block_action_sum hτ hM hc h hp).1 J fun j hj => of_not_not (hJ j hj)

theorem blockControl_measurable (hτ : StrictMono τ) (N : ℕ) (k₀ : BraidLabel) (M : ℝ) :
    MeasurableSet {X | BlockControl hτ N k₀ M X} := by
  unfold BlockControl
  rw [Set.ofPred_forall]
  exact MeasurableSet.iInter fun ℓ => measurableSet_le
    (Finset.measurable_sum _ fun j _ => blockMaximum_measurable hτ k₀ j ℓ) measurable_const

theorem path_tests (hν : ScaledModel ν ρ)
    (hX : MeasurePreserving X₀ P (ν : Measure RationalField))
    (hM : 0 ≤ M) (h : UniformCellBound ρ 1 4 1 1 M)
    (hτ : TimedBlocks τ N) (hε : 0 < ε)
    (hY : ∀ i, Measurable (Y₀ i)) (hi : iIndepFun Y₀ P)
    (hA : ∀ i k, MeasurableSet (A₀ i k))
    (ht : ∀ i k, P.real (Y₀ i ⁻¹' A₀ i k) ≤ exp (-testCost (listCost M) ε))
    (k₀ : BraidLabel) :
    P.real {ω | ¬ PathTests Y₀ A₀ X₀ τ k₀ M ε ω} ≤ 2*exp (-(N:ℝ)) := by
  have he := preserving_failure hX (blockControl_measurable hτ.1 N k₀ M)
    (block_control_tail hν hM h hτ k₀)
  have hh := list_tests hY hi (listCost_pos hM).le hε
    (A₀ := testsAtLabels A₀ k₀) (fun _ _ => hA _ _) (fun _ _ => ht _ _)
  have hg := failure_pair he hh
  refine (measureReal_mono ?_).trans (hg.trans_eq (by ring))
  exact fun _ hw hp => hw (path_tests_of_few hτ hM hε hp.1 hp.2)

end FPP3
