module

public import FPP3.Braids.BlockLocalization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing whether a path step stays within a fixed neighborhood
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

def envelopeTest (τ : ℕ → ℚ) (K : ℝ) (j : Fin N) (k₀ : BraidLabel) : Set RationalField :=
  {X | ¬ LinearEnvelope (translateRational 0 (labelPosition 1 k₀) X)
    (τ j.val) (τ (j.val+1)) K}

theorem envelopeTest_measurable (τ : ℕ → ℚ) (K : ℝ) (j : Fin N) (k₀ : BraidLabel) :
    MeasurableSet (envelopeTest τ K j k₀) :=
  ((linearEnvelope_closed _ _ _).measurableSet.preimage
    (translateRational_continuous _ _).measurable).compl

def LocalBlock (τ : ℕ → ℚ) (w : RationalTrajectory)
    (k₀ : BraidLabel) (ℓ : Fin N → BraidLabel) (R : ℝ) (j : Fin N) : Prop :=
  ∀ t ∈ Icc (τ j.val) (τ (j.val+1)),
    dist (w t) (labelPosition 1 (nodeLabel k₀ ℓ j.val)) ≤ R

def GoodBlocks (τ : ℕ → ℚ) (N : ℕ) (k₀ : BraidLabel) (R B ε : ℝ) (X : RationalField) : Prop :=
  ∀ (w : RationalTrajectory) (ℓ : Fin N → BraidLabel), PathLabels τ w k₀ ℓ →
    ∀ D : Fin N → ℝ, BlockActions X τ w D →
      ManySteps ε (fun j => CheapBlock τ w D B j ∧ LocalBlock τ w k₀ ℓ R j)

theorem local_blocks (hτ : TimedBlocks τ N) (hK : 0 ≤ K)
    (ht : PathTests (fun j X => timeRows τ N X j) (envelopeTest τ K)
      id τ k₀ M ε X) :
    GoodBlocks τ N k₀ (confinementRadius 4 K 1 (listCost M/ε)) (listCost M/ε) (ε+ε) X := by
  intro w ℓ h D hp
  refine (ht w ℓ h D hp).mono ?_
  intro j hj
  refine ⟨hj.1,?_⟩
  intro u hu
  exact localized_block hK (hτ.2 j.val j.isLt).2 (of_not_not hj.2) (hp.1 j)
    (labelCube_radius zero_le_one (h _ j.isLt.le)) hj.1.2 hu

theorem good_blocks_tail (hν : ScaledModel ν ρ)
    (hM : 0 ≤ M) (h : UniformCellBound ρ 1 4 1 1 M)
    (hτ : TimedBlocks τ N) (hε : 0 < ε) (hK : 0 ≤ K)
    (hh : ∀ a b : ℚ, (b:ℝ)-a ≤ 4 → ∀ p : BraidSpace,
        (ν : Measure RationalField).real {X | ¬ LinearEnvelope (translateRational 0 p X) a b K} ≤
          exp (-testCost (listCost M) ε)) (k₀ : BraidLabel) :
    (ν : Measure RationalField).real {X | ¬ GoodBlocks τ N k₀
      (confinementRadius 4 K 1 (listCost M/ε)) (listCost M/ε) (ε+ε) X} ≤ 2*exp (-(N:ℝ)) := by
  have hi := hν.2.2.2.1 (Fin N) (fun j => (τ j.val:ℝ)) (fun j => (τ (j.val+1):ℝ))
    (row_intervals_disjoint hτ.1 N)
  have he (j : Fin N) (k : BraidLabel) : (ν : Measure RationalField).real
      ((fun X => timeRows τ N X j) ⁻¹' envelopeTest τ K j k) ≤ exp (-testCost (listCost M) ε) := by
    refine (measureReal_mono ?_).trans (hh _ _ (hτ.2 _ j.isLt).2 (labelPosition 1 k))
    exact fun _ hx hf => hx hf.restrict_time
  refine (measureReal_mono ?_).trans (path_tests hν (MeasurePreserving.id _)
    hM h hτ hε (fun _ => (restrictRational_continuous _ _).measurable)
    hi (envelopeTest_measurable τ K) he k₀)
  exact fun _ hx hp => hx (local_blocks hτ hK hp)

end FPP3
