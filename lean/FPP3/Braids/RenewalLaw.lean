module

public import FPP3.Braids.RenewalObservation
public import FPP3.Braids.KernelTests
public import FPP3.Braids.RenewalSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Idempotence of conditional laws on almost every sampled pair
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]


theorem renewal_law (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ) :
    ∀ᵐ ω ∂μ, ∀ᵐ y ∂(renewal μ hm ω), renewal μ hm ω = renewal μ hm y := by
  have hh (T : Finset ℕ) := renewal_observation μ hm
    (renewal_measurable μ hm (measurableSet_generatorIntersection Ω T))
  filter_upwards [nested_ae_all hh] with ω h
  filter_upwards [h] with y he
  refine ext_of_generate_finite _ generatorIntersection_generate
    (generatorIntersection_pi Ω) ?_ (by simp)
  rintro _ ⟨T,rfl⟩
  exact (measureReal_eq_measureReal_iff).mp (he T)

end FPP3
