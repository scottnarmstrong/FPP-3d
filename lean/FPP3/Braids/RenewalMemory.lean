module

public import FPP3.Braids.KernelTests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The law of a renewed projection depends only on the current projection
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]


theorem renewal_memory [MeasurableSpace.CountablyGenerated Ω]
    {Z : Ω → Ω} (hZ : Measurable Z) (hz : ∀ x, Z (Z x) = Z x)
    (h₂ : m₂ ≤ mΩ) (h₃ : m₃ ≤ mΩ)
    (hi : Indep (mΩ.comap Z) m₂ μ)
    (hs : ∀ D, MeasurableSet[m₃] D →
      ∃ U, MeasurableSet[(m₃ ⊓ mΩ.comap Z) ⊔ m₂] U ∧ D =ᵐ[μ] U) :
    ∃ L : Kernel Ω Ω, ∀ᵐ ω ∂μ, (renewal μ h₃ ω).map Z = L (Z ω) := by
  have hm : m₃ ⊓ mΩ.comap Z ≤ mΩ := inf_le_left.trans h₃
  let L := (renewal μ hm).map Z
  refine ⟨L,?_⟩
  let f (ω : Ω) := (renewal μ h₃ ω).map Z
  let g (ω : Ω) := L (Z ω)
  have hf (ω : Ω) : IsProbabilityMeasure (f ω) :=
    (Measure.isProbabilityMeasure_map_iff hZ.aemeasurable).mpr inferInstance
  have hg (ω : Ω) : IsProbabilityMeasure (g ω) := by
    unfold g L
    rw [Kernel.map_apply _ hZ]
    exact (Measure.isProbabilityMeasure_map_iff hZ.aemeasurable).mpr inferInstance
  refine law_test_ae (f:=f) (g:=g) ?_
  intro A hA
  have ha : MeasurableSet[mΩ.comap Z] (Z ⁻¹' A) := ⟨A,hA,rfl⟩
  have he := renewal_reduce hZ.comap_le h₂ h₃ hi hs ha
  have ht : Measurable[mΩ.comap Z] (fun ω => (renewal μ hm ω).real (Z ⁻¹' A)) :=
    (renewal_measurable μ hm (hZ hA)).mono inf_le_right le_rfl
  filter_upwards [he] with ω hw
  have hu := ht.factorsThrough (show Z ω = Z (Z ω) from (hz ω).symm)
  unfold f g L
  rw [Kernel.map_apply _ hZ]
  simp only [measureReal_def,Measure.map_apply hZ hA]
  exact hw.trans hu

end FPP3
