module

public import FPP3.Braids.RenewalAgreement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An event occurs only on fibers of positive conditional probability
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]


theorem renewal_lift (hm : m₀ ≤ mΩ) {P : Ω → Prop} (hp : ∀ᵐ ω ∂μ, P ω) :
    ∀ᵐ ω ∂μ, ∀ᵐ y ∂(renewal μ hm ω), P y := by
  apply Measure.ae_ae_of_ae_comp
  rwa [renewal_stationary]

theorem renewal_support (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ)
    (hA : MeasurableSet A) :
    ∀ᵐ ω ∂μ, (renewal μ hm ω).real A = 0 → ω ∉ A := by
  let D := {ω | (renewal μ hm ω).real A = 0}
  have hD : MeasurableSet[m₀] D :=
    (renewal_measurable μ hm hA) (measurableSet_singleton (0:ℝ))
  have hh : μ.real (D ∩ A) = 0 := by
    rw [← renewal_integral μ hm hD hA]
    have he : (fun ω => (renewal μ hm ω).real A) =ᵐ[μ.restrict D] fun _ => 0 :=
      (ae_restrict_mem (hm _ hD)).mono fun _ h => h
    rw [integral_congr_ae he,integral_zero]
  have hu : ∀ᵐ ω ∂μ, ω ∉ D ∩ A := by
    rw [ae_iff]
    simp only [not_not]
    change μ (D ∩ A) = 0
    exact (measureReal_eq_zero_iff).mp hh
  exact hu.mono fun _ h h' ha => h ⟨h',ha⟩

end FPP3
