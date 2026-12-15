module

public import FPP3.Braids.CompactExhaustion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Eventual agreement of compact action tests and convergence of their probabilities
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}
variable {M : ℕ → Set ℚ}

theorem actionHit_eventually (hK : IsCompact K) (hM : Monotone M) (hS : ⋃ j, M j = S) (s t : ℚ) (c : ℝ) (X : RationalField) :
    ∀ᶠ j in atTop, X ∈ actionHit K (M j) s t c ↔ X ∈ actionHit K S s t c := by
  rw [← actionHit_exhaustion hK hM hS s t c,mem_iInter]
  by_cases hh : ∀ j, X ∈ actionHit K (M j) s t c
  · exact Eventually.of_forall fun j => iff_of_true (hh j) hh
  obtain ⟨i,hi⟩ := not_forall.mp hh
  filter_upwards [eventually_ge_atTop i] with j hj
  exact iff_of_false (fun h => hi (actionHit_antitone hM K s t c hj h)) hh

theorem actionHit_limit (ν : ProbabilityMeasure RationalField)
    (hK : IsCompact K) (hM : Monotone M) (hS : ⋃ j, M j = S) (s t : ℚ) (c : ℝ) :
    Tendsto (fun j => (ν : Measure RationalField) (actionHit K (M j) s t c)) atTop
      (𝓝 ((ν : Measure RationalField) (actionHit K S s t c))) := by
  rw [← actionHit_exhaustion hK hM hS s t c]
  exact tendsto_measure_iInter_atTop
    (fun j => (actionHit_measurable hK (M j) s t c).nullMeasurableSet)
    (actionHit_antitone hM K s t c) ⟨0,measure_ne_top _ _⟩

end FPP3
