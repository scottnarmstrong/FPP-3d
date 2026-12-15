module

public import FPP3.Braids.RenewalAgreement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Agreement of countably generated observations under resampling
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]


theorem renewal_observation [MeasurableSpace.CountablyGenerated Ξ] [MeasurableSpace.SeparatesPoints Ξ]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ)
    (hS : Measurable[m₀] S) :
    ∀ᵐ ω ∂μ, ∀ᵐ y ∂(renewal μ hm ω), S ω = S y := by
  let G := MeasurableSpace.natGeneratingSequence Ξ
  have he (n : ℕ) := renewal_same μ hm
    (hS (MeasurableSpace.measurableSet_natGeneratingSequence (α:=Ξ) n))
  have hs : @MeasurableSpace.SeparatesPoints Ξ (MeasurableSpace.generateFrom (Set.range G)) := by
    unfold G
    rw [MeasurableSpace.generateFrom_natGeneratingSequence]
    infer_instance
  refine (nested_ae_all he).mono fun ω hω => hω.mono fun y hy => ?_
  refine MeasurableSpace.separating_of_generateFrom (Set.range G) (S ω) (S y) ?_
  rintro _ ⟨n,rfl⟩
  exact hy n

end FPP3
