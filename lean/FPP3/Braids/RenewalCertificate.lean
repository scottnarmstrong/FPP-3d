module

public import FPP3.Braids.ShellRenewal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform conditional success probability from the shell tests
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}
variable {Q : ℕ → ℕ → E → ℝ} {Z : ℝ}


open scoped Classical

omit [MeasurableSpace Ω] [MeasurableSpace E] in
theorem unspoiled_tests {ω : Ω} (hk : k ∈ S)
    (hu : k ∉ spoiled (shellFailureTest A Q) Y S ω) (j : ℕ) :
    Y j ω ∉ A j k ∧ Q j k (Y j ω) < dyadicSize (shellDistance j k)/80 := by
  have hh : Y j ω ∉ shellFailureTest A Q j k :=
    fun h => hu (Finset.mem_filter.mpr ⟨hk,j,h⟩)
  exact ⟨fun h => hh (Or.inl h),lt_of_not_ge (fun h => hh (Or.inr h))⟩

omit [MeasurableSpace Ω] [MeasurableSpace E] in
theorem unspoiled_renewal {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'}
    [IsProbabilityMeasure P'] {ω : Ω} {U : ℕ → Set Ω'} (hk : k ∈ S)
    (hu : k ∉ spoiled (shellFailureTest A Q) Y S ω)
    (ht : ∀ j, P'.real (U j) ≤ Q j k (Y j ω)) :
    P'.real (⋃ j, U j) ≤ 1/20 := by
  refine countable_failure (g:=fun j => dyadicSize (shellDistance j k)/80)
    (fun j => div_nonneg (dyadicSize_pos _).le (by norm_num))
    (fun j => (ht j).trans (unspoiled_tests hk hu j).2.le) ?_
  intro J
  rw [← Finset.sum_div]
  linarith only [shellDistance_dyadic k J]

end FPP3
