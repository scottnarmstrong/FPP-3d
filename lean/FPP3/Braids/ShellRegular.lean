module

public import FPP3.Braids.ShellKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two-sided regularity before and after renewal
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {Q : Bool → ℕ → ℕ → RationalField → ℝ}
variable {κ : ℕ → Kernel RationalField RationalField}


def ShellRegular (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (k : ℕ) (X : RationalField) : Prop :=
  ∀ σ j, X ∉ badShell ν ρ C Z t z σ j k

theorem shellRegular_measurable (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (k : ℕ) :
    MeasurableSet {X | ShellRegular ν ρ C Z t z k X} := by
  unfold ShellRegular
  simp only [Set.ofPred_forall]
  exact MeasurableSet.iInter fun σ => MeasurableSet.iInter fun j =>
    (badShell_measurable _ _ _ _ _ _ _ _ _).compl

def ShellCertified (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (κ : ℕ → Kernel RationalField RationalField)
    (k : ℕ) (X : RationalField) : Prop :=
  ShellRegular ν ρ C Z t z k X ∧
  (κ k X).real {Y | ¬ShellRegular ν ρ C Z t z k Y} ≤ 1/10

theorem shell_certified [∀ k, IsMarkovKernel (κ k)]
    (hk : k ∈ S) (hu : ∀ σ, k ∉ failedTrials ν ρ C Z t z Q S X σ)
    (he : ∀ σ j k, (κ k X).real (badShell ν ρ C Z t z σ j k) =
        Q σ j k (shellObservation t σ j X)) :
    ShellCertified ν ρ C Z t z κ k X := by
  refine ⟨fun σ j => ?_,?_⟩
  · have hh := (unspoiled_tests hk (hu σ) j).1
    change X ∉ shellObservation t σ j ⁻¹' badShell ν ρ C Z t z σ j k at hh
    rwa [badShell_preimage] at hh
  let U (σ : Bool) := ⋃ j, badShell ν ρ C Z t z σ j k
  have hh (σ : Bool) : (κ k X).real (U σ) ≤ 1/20 :=
    unspoiled_renewal hk (hu σ) (fun j => (he σ j k).le)
  refine (measureReal_mono ?_).trans ((measureReal_union_le (U true) (U false)).trans
    ((add_le_add (hh true) (hh false)).trans_eq (by norm_num)))
  intro Y hy
  by_contra hb
  exact hy fun σ j hx => hb (by
    cases σ
    · exact Or.inr (mem_iUnion.mpr ⟨j,hx⟩)
    exact Or.inl (mem_iUnion.mpr ⟨j,hx⟩))

end FPP3
