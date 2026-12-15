module

public import FPP3.Braids.ShellLaw
public import FPP3.Braids.FrequentShellTests
public import FPP3.Braids.RenewalCertificate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Additional tests for the probability of failure after renewal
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


def ShellTrial (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (Q : Bool → ℕ → ℕ → RationalField → ℝ) : Prop :=
  ∀ σ j k, Measurable (Q σ j k) ∧ (∀ X, 0 ≤ Q σ j k X) ∧
    IntegralBound (ν : Measure RationalField)
      (fun X => Q σ j k (shellObservation t σ j X))
      ((ν : Measure RationalField).real (badShell ν ρ C Z t z σ j k))

theorem shellTrial_empty (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) :
    ShellTrial ν ρ C Z t z (fun _ _ _ _ => 0) := by
  intro σ j k
  exact ⟨measurable_const,fun _ => le_rfl,integrable_const _,by simp⟩

noncomputable def failedTrials (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (Q : Bool → ℕ → ℕ → RationalField → ℝ)
    (S : Finset ℕ) (X : RationalField) (σ : Bool) : Finset ℕ :=
  spoiled (shellFailureTest (badShell ν ρ C Z t z σ) (Q σ)) (shellObservation t σ) S X

theorem ShellLaw.trial_rate (h : ShellLaw ν ρ C) (hi : RationalIndependent ν)
    (hδ : 0 < δ) (hK : 0 < K) (hM : 0 ≤ M) :
    ∃ Z : ℝ, 1 ≤ Z ∧ ∀ t z Q, ShellTrial ν ρ C Z t z Q →
      ∀ (S : Finset ℕ) (n : ℕ), K*(n:ℝ) ≤ S.card → ∀ σ : Bool,
      (ν : Measure RationalField).real
        {X | δ*(S.card:ℝ) ≤ ((failedTrials ν ρ C Z t z Q S X σ).card:ℝ)}
        ≤ exp (-M*(n:ℝ)) := by
  obtain ⟨Z,hZ,hh⟩ := frequent_shell_tests (Ω:=RationalField) (E:=RationalField)
    hδ hK hM (by norm_num : (0:ℝ) < 5000)
  refine ⟨Z,hZ,fun t z Q hq S n hs σ => ?_⟩
  have ht := h Z (zero_le_one.trans hZ) t z σ
  exact hh _ (shellObservation t σ) (shellObservation_measurable t σ)
    (shellObservation_independent hi t σ) _ _ (badShell_measurable ν ρ C Z t z σ)
    (fun j k => (hq σ j k).1) (fun j k => (hq σ j k).2.1)
    (fun j k => by rw [badShell_preimage]; exact ht j k)
    (fun j k => (hq σ j k).2.2.enlarge (ht j k)) S n hs

end FPP3
