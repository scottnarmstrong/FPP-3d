module

public import FPP3.Braids.RenewalMemory
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Resampling preserves the events on which we condition
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]


theorem renewal_self (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ)
    (hA : MeasurableSet[m₀] A) :
    (fun ω => (renewal μ hm ω).real A) =ᵐ[μ] eventTest A := by
  have he : Measurable[m₀] (eventTest A) := measurable_const.indicator hA
  have hi : Integrable (eventTest A) μ :=
    (eventTest_unit A).integrable (eventTest_measurable (hm _ hA))
  have hh : (fun ω => (renewal μ hm ω).real A) =ᵐ[μ] μ[eventTest A|m₀] :=
    condExpKernel_ae_eq_condExp hm (hm _ hA)
  rwa [condExp_of_stronglyMeasurable hm he.stronglyMeasurable hi] at hh

theorem renewal_same (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ)
    (hA : MeasurableSet[m₀] A) :
    ∀ᵐ ω ∂μ, ∀ᵐ y ∂(renewal μ hm ω), ω ∈ A ↔ y ∈ A := by
  filter_upwards [renewal_self μ hm hA,renewal_self μ hm hA.compl] with ω h h'
  by_cases hw : ω ∈ A
  · have hh : ω ∉ Aᶜ := fun he => he hw
    have hu := (measureReal_eq_zero_iff).mp (h'.trans (eventTest_notMem hh))
    simp only [ae_iff,hw,true_iff]
    exact hu
  have hu := (measureReal_eq_zero_iff).mp (h.trans (eventTest_notMem hw))
  simpa [ae_iff,hw] using hu

omit [StandardBorelSpace Ω] [IsProbabilityMeasure μ] in
theorem nested_ae_all {ι : Sort*} [Countable ι] {κ : Ω → Measure Ω}
    {P : Ω → Ω → ι → Prop} (h : ∀ i, ∀ᵐ ω ∂μ, ∀ᵐ y ∂(κ ω), P ω y i) :
    ∀ᵐ ω ∂μ, ∀ᵐ y ∂(κ ω), ∀ i, P ω y i :=
  (ae_all_iff.mpr h).mono fun _ he => ae_all_iff.mpr he

end FPP3
