module

public import FPP3.Braids.RenewalLaw
public import FPP3.Braids.SharedSymmetry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reversibility of exterior resampling
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]


theorem renewal_shared (μ : Measure Ω) [IsProbabilityMeasure μ] [Nonempty Ω]
    (hm : m₀ ≤ mΩ) :
    μ ⊗ₘ renewal μ hm = @sharedLaw Ω Ω mΩ (m₀ ⊓ mΩ) _ _ μ _ id (measurable_id'' (inf_le_right : m₀ ⊓ mΩ ≤ mΩ)) := by
  unfold sharedLaw renewal
  rw [condExpKernel_eq]
  rfl

theorem renewal_swap (μ : Measure Ω) [IsProbabilityMeasure μ] [Nonempty Ω]
    (hm : m₀ ≤ mΩ) :
    MeasurePreserving Prod.swap (μ ⊗ₘ renewal μ hm) (μ ⊗ₘ renewal μ hm) := by
  rw [renewal_shared μ hm]
  exact @sharedLaw_swap Ω Ω mΩ (m₀ ⊓ mΩ) id _ _ μ _ _

theorem renewal_first (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ) :
    MeasurePreserving Prod.fst (μ ⊗ₘ renewal μ hm) μ :=
  ⟨measurable_fst,Measure.fst_compProd _ _⟩

theorem renewal_second (μ : Measure Ω) [IsProbabilityMeasure μ] (hm : m₀ ≤ mΩ) :
    MeasurePreserving Prod.snd (μ ⊗ₘ renewal μ hm) μ :=
  ⟨measurable_snd,(Measure.snd_compProd _ _).trans (renewal_stationary _ _)⟩

end FPP3
