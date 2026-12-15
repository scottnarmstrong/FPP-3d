module

public import FPP3.Braids.ShellTrials
public import Mathlib.Probability.Kernel.Composition.MeasureComp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The conditional test furnished by a localized renewal kernel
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


theorem stationary_kernel_bound {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {L : Kernel Ω Ω} [IsMarkovKernel L]
    (hl : L ∘ₘ P = P) {A : Set Ω} (ha : MeasurableSet A) :
    IntegralBound P (fun ω => (L ω).real A) (P.real A) := by
  refine IntegralBound.from_lintegral (Kernel.measurable_coe L ha).ennreal_toReal
    (fun _ => measureReal_nonneg) measureReal_nonneg ?_
  have he : (∫⁻ ω, (L ω) A ∂P) = P A := by
    exact (Measure.bind_apply ha L.aemeasurable).symm.trans (congrArg (fun μ => μ A) hl)
  simp_rw [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)]
  exact he.le

def ShellLocal (ν : ProbabilityMeasure RationalField) (t : ℚ)
    (κ : ℕ → Kernel RationalField RationalField) : Prop :=
  ∀ k : ℕ, κ k ∘ₘ (ν : Measure RationalField) = (ν : Measure RationalField) ∧
    ∀ (σ : Bool) (j : ℕ), ∃ L : Kernel RationalField RationalField,
      ∀ᵐ X ∂(ν : Measure RationalField),
        (κ k X).map (shellObservation t σ j) = L (shellObservation t σ j X)

theorem ShellLocal.test [∀ k, IsMarkovKernel (κ k)] (h : ShellLocal ν t κ)
    (ρ C Z : ℝ) (z : BraidSpace) :
    ∃ Q, ShellTrial ν ρ C Z t z Q ∧
      ∀ᵐ X ∂(ν : Measure RationalField), ∀ σ j k,
        (κ k X).real (badShell ν ρ C Z t z σ j k) = Q σ j k (shellObservation t σ j X) := by
  choose L hL using fun σ j k => (h k).2 σ j
  let Q (σ : Bool) (j k : ℕ) (X : RationalField) :=
    (L σ j k X).real (badShell ν ρ C Z t z σ j k)
  have he (σ : Bool) (j k : ℕ) : ∀ᵐ X ∂(ν : Measure RationalField),
      (κ k X).real (badShell ν ρ C Z t z σ j k) = Q σ j k (shellObservation t σ j X) := by
    filter_upwards [hL σ j k] with X hx
    dsimp only [Q,Measure.real]
    rw [← hx,Measure.map_apply (shellObservation_measurable _ _ _) (badShell_measurable _ _ _ _ _ _ _ _ _),
      badShell_preimage]
  refine ⟨Q,?_,ae_all_iff.mpr fun σ => ae_all_iff.mpr fun j => ae_all_iff.mpr (he σ j)⟩
  intro σ j k
  have ha := badShell_measurable ν ρ C Z t z σ j k
  have hm : Measurable (Q σ j k) := (Kernel.measurable_coe _ ha).ennreal_toReal
  exact ⟨hm,fun _ => measureReal_nonneg,(stationary_kernel_bound (h k).1 ha).mono
    (hm.comp (shellObservation_measurable _ _ _)) (fun _ => measureReal_nonneg)
    ((he σ j k).mono (fun _ hu => hu.ge))⟩

end FPP3
