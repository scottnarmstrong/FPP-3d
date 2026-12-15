module

public import FPP3.Braids.ConditionalPairLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A coupling which keeps the exterior gives the required relative disintegration
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]
variable {κ : Kernel Ω Ω} [IsMarkovKernel κ]
variable {ν : ProbabilityMeasure RationalField} {R : ProbabilityMeasure (RationalField × RationalField)}
    {A₀ : Set RationalField} {u v s t : ℝ} {E E₁ E₂ : Set BraidSpace}
attribute [local instance] rational_second_countable rational_borel_space rational_polish


omit [StandardBorelSpace Ω] [IsMarkovKernel κ] in
theorem conditioningPair_of_agreement (hA : MeasurableSet A) (hm : m₀ ≤ mΩ)
    (hs : MeasurePreserving Prod.snd (μ ⊗ₘ κ) (μ[|A]))
    (he : m₀ ≤ agreementInfo (μ ⊗ₘ κ)) :
    ConditioningPair μ κ m₀ A := by
  intro D hD B hB
  have hh : D ×ˢ B =ᵐ[μ ⊗ₘ κ] Prod.snd ⁻¹' (D ∩ B) := by
    have hu : ∀ᵐ z ∂(μ ⊗ₘ κ), z.1 ∈ D ↔ z.2 ∈ D := he _ hD
    filter_upwards [hu] with z hz
    exact propext (and_congr hz Iff.rfl)
  have he' : (μ ⊗ₘ κ) (D ×ˢ B) = (μ[|A]) (D ∩ B) :=
    (measure_congr hh).trans (hs.measure_preimage ((hm _ hD).inter hB).nullMeasurableSet)
  have hr : (μ ⊗ₘ κ).real (D ×ˢ B) = (μ[|A]).real (D ∩ B) :=
    congrArg ENNReal.toReal he'
  rw [hr,cond_real_apply _ hA,inter_left_comm A D B]

theorem LocalLowering.relative (h : LocalLowering ν A₀ u v E R)
    (hA : MeasurableSet A₀) (hm : exteriorInfo s t E₂ ≤ exteriorInfo u v E) :
    ConditioningPair ν.toMeasure R.toMeasure.condKernel (exteriorInfo s t E₂) A₀ := by
  refine conditioningPair_of_agreement hA (hm.trans (exteriorInfo_le _ _ _)) ?_ ?_
  · rw [h.1.kernel]
    exact h.1.2.1
  rw [h.1.kernel]
  exact hm.trans h.exterior

end FPP3
