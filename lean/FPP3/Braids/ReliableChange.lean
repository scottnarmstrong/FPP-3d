module

public import FPP3.Braids.RenewalIntersection
public import FPP3.Braids.ForcingLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A conditional bound for a single predictable local lowering
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {ν : ProbabilityMeasure RationalField} {R : ProbabilityMeasure (RationalField × RationalField)}
    {A B D G F : Set RationalField} {δ p q s t u v : ℝ} {E E₁ E₂ E₃ : Set BraidSpace}
    {X Y Z : RationalField}


def ReliableChange (A B : Set RationalField) (u v : ℝ) (E : Set BraidSpace)
    (X Y : RationalField) : Prop :=
  (LocalChange A u v E X Y ∧ TypicalField X ∧ TypicalField Y) ∧ Y ∉ B

theorem LocalLowering.predictable (h : LocalLowering ν A u v E R)
    (hν : MomentLimit ν) (hp : 0 < p) (h₁ : p ≤ (ν : Measure RationalField).real A)
    (hf : (ν : Measure RationalField).real B ≤ q * (ν : Measure RationalField).real A)
    (hA : MeasurableSet[interiorInfo u v E₁] A)
    (hB : MeasurableSet[interiorInfo u v E₁] B)
    (hδ : 0 < δ) (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂)
    (h₀ : exteriorInfo s t E₃ ≤ exteriorInfo u v E₂)
    (h₂ : exteriorInfo u v E₂ ≤ exteriorInfo u v E)
    (hD : MeasurableSet[exteriorInfo u v E₂] D) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      AdaptiveStep (renewal (ν : Measure RationalField) (exteriorInfo_le s t E₃) X)
        D A (ReliableChange A B u v E) p q := by
  let L := R.toMeasure.condKernel
  have ha := interiorInfo_le _ _ _ _ hA
  have hu : ∀ᵐ X ∂(ν : Measure RationalField), TypicalField X :=
    hν.1.regular.and hν.1.unit_budget
  have hz : ∀ᵐ Y ∂((ν : Measure RationalField)[|A]), TypicalField Y :=
    ae_iff.mpr (cond_absolutelyContinuous (ae_iff.mp hu))
  have he : ∀ᵐ z ∂((ν : Measure RationalField) ⊗ₘ L), z.1 ∈ D →
      z.2 ∈ D ∧ (LocalChange A u v E z.1 z.2 ∧ TypicalField z.1 ∧ TypicalField z.2) := by
    unfold L
    rw [h.1.kernel]
    have ht : ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), z.1 ∈ D ↔ z.2 ∈ D :=
      h.exterior _ (h₂ _ hD)
    filter_upwards [ht,h.1.2.2,h.2,h.1.1.quasiMeasurePreserving.ae hu,
      h.1.2.1.quasiMeasurePreserving.ae hz] with z h₃ h₄ h₅ h₆ h₇
    exact fun hx => ⟨h₃.mp hx,⟨h₄,h₅⟩,h₆,h₇⟩
  have hi := interior_independence hν.1.2.2.2.1 hν.1.1.2.2.2.2.2.1 hν.1.2.1
    u v hδ hd hE
  have hh := renewal_activation (interiorInfo_le _ _ _) (exteriorInfo_le _ _ _) h₀
    hi hD hA hB hf
  have hpos := (measureReal_ne_zero_iff).mp (hp.trans_le h₁).ne'
  filter_upwards [hh,(h.relative ha (h₀.trans h₂)).law (exteriorInfo_le _ _ _) ha hpos
    (hh.mono fun _ hx => hx.1),renewal_transition_ae (exteriorInfo_le s t E₃) he]
      with X hX hL hR
  exact adaptive_step ha hL hR hp (h₁.trans_eq hX.1.symm) hX.2.1 hX.2.2

end FPP3
