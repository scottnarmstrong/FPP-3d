module

public import FPP3.Braids.ResampledPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Full probability assertions under a resampled pair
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


theorem renewal_transition_ae (hm : m₀ ≤ mΩ)
    {P : Ω × Ω → Prop} (hp : ∀ᵐ z ∂(μ ⊗ₘ κ), P z) :
    ∀ᵐ ω ∂μ, ∀ᵐ z ∂(renewal μ hm ω ⊗ₘ κ), P z := by
  let D := {z | ¬P z}
  let T := toMeasurable (μ ⊗ₘ κ) D
  have ht := measurableSet_toMeasurable (μ ⊗ₘ κ) D
  have he : ∀ᵐ z ∂(μ ⊗ₘ κ), z ∉ T :=
    ae_iff.mpr (by
      simp only [not_not]
      change (μ ⊗ₘ κ) T = 0
      exact (measure_toMeasurable (μ:=μ ⊗ₘ κ) D).trans (ae_iff.mp hp))
  have hh : ∀ᵐ ω ∂μ, ∀ᵐ x ∂(renewal μ hm ω), ∀ᵐ y ∂(κ x), (x,y) ∉ T := by
    refine Measure.ae_ae_of_ae_comp ?_
    rw [renewal_stationary]
    exact Measure.ae_ae_of_ae_compProd he
  refine hh.mono fun ω hw => ?_
  have hu : ∀ᵐ z ∂(renewal μ hm ω ⊗ₘ κ), z ∉ T :=
    Measure.ae_compProd_of_ae_ae ht.compl hw
  exact hu.mono fun z hz => Classical.byContradiction fun h => hz (subset_toMeasurable _ D h)

omit [StandardBorelSpace Ω] in
theorem rectangle_projections (μ : Measure Ω) [IsProbabilityMeasure μ]
    (κ : Kernel Ω Ω) [IsMarkovKernel κ] :
    MeasurePreserving Prod.fst (μ ⊗ₘ κ) μ ∧ MeasurePreserving Prod.snd (μ ⊗ₘ κ) (μ ⊗ₘ κ).snd :=
  ⟨⟨measurable_fst,Measure.fst_compProd _ _⟩,⟨measurable_snd,rfl⟩⟩

end FPP3
