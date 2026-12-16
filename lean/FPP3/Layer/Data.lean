module

public import FPP3.Portal.Setup
public import FPP3.Braids.LocalLowering
public import FPP3.Braids.UnitTail

/-!
# Data of a local lowering in one slot layer

The crossing event is spatially confined. Both it and the exceptional
event are visible from outside any disjoint time layer.
-/

@[expose] public section

open MeasureTheory Set Metric Real

namespace FPP3

structure SlotLayer (ν : ProbabilityMeasure RationalField) (o : ℚ) (z : BraidSpace)
    (H ε ζ Λ δ : ℝ) where
  A : Set RationalField
  B : Set RationalField
  R : ProbabilityMeasure (RationalField × RationalField)
  ma : MeasurableSet A
  mb : MeasurableSet B
  mass : unitTail ν H / 2 ≤ (ν : Measure RationalField).real A
  fail : (ν : Measure RationalField).real B ≤ δ * unitTail ν H
  localize : LocalLowering ν A (o : ℝ) ((o + 1 : ℚ) : ℝ) (ball z √(Λ * H))ᶜ R
  good : ∀ᵐ t ∂R.toMeasure, t.2 ∉ B → PortalLowering t.1 t.2 o z H ε ζ Λ
  extA : ∀ s t : ℝ, ∀ E : Set BraidSpace,
    t ≤ (o : ℝ) ∨ ((o + 1 : ℚ) : ℝ) ≤ s → MeasurableSet[exteriorInfo s t E] A
  extB : ∀ s t : ℝ, ∀ E : Set BraidSpace,
    t ≤ (o : ℝ) ∨ ((o + 1 : ℚ) : ℝ) ≤ s → MeasurableSet[exteriorInfo s t E] B
  space : MeasurableSet[spatialActionInfo (closedBall z (√(Λ * H) / 2))] A

end FPP3
