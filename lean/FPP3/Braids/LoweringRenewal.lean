module

public import FPP3.Braids.LoweringPair
public import FPP3.Braids.ResampledSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional law and pathwise guarantees of a local lowering after renewal
-/

@[expose] public section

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


def LocalChange (A : Set RationalField) (u v : ℝ) (E : Set BraidSpace)
    (X Y : RationalField) : Prop :=
  FieldLe Y X ∧ Y ∈ A ∧ SameTimeExterior u v X Y ∧ SameSpatialActions E X Y

theorem LocalLowering.resample (h : LocalLowering ν A₀ u v E R)
    (hA : MeasurableSet A₀) (hp : (ν : Measure RationalField) A₀ ≠ 0)
    (hm : exteriorInfo s t E₂ ≤ exteriorInfo u v E)
    (hi : ∀ᵐ X ∂(ν : Measure RationalField),
      (renewal (ν : Measure RationalField) (exteriorInfo_le s t E₂) X).real A₀ =
      (ν : Measure RationalField).real A₀) :
    ∀ᵐ X ∂(ν : Measure RationalField),
    let Q := renewal (ν : Measure RationalField) (exteriorInfo_le s t E₂) X
    ∃ π₀ : Measure (RationalField × RationalField), IsProbabilityMeasure π₀ ∧
      MeasurePreserving Prod.fst π₀ Q ∧ MeasurePreserving Prod.snd π₀ (Q[|A₀]) ∧
      ∀ᵐ z ∂π₀, LocalChange A₀ u v E z.1 z.2 := by
  let L := R.toMeasure.condKernel
  have he : ∀ᵐ z ∂((ν : Measure RationalField) ⊗ₘ L), LocalChange A₀ u v E z.1 z.2 := by
    unfold L
    rw [h.1.kernel]
    exact h.1.2.2.and h.2
  filter_upwards [(h.relative hA hm).law (exteriorInfo_le s t E₂) hA hp hi,
    renewal_transition_ae (exteriorInfo_le s t E₂) he] with X hX he'
  let Q := renewal (ν : Measure RationalField) (exteriorInfo_le s t E₂) X
  obtain ⟨hl,hr⟩ := rectangle_projections Q L
  exact ⟨Q ⊗ₘ L,inferInstance,hl,⟨measurable_snd,hr.map_eq.trans hX⟩,he'⟩

end FPP3
