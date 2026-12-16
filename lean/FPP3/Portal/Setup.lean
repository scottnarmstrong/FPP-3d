module

public import FPP3.Braids.FastMeetingBound
public import FPP3.Braids.LoweredBand

/-!
# A block with two guards

The block is `[-W,W]`. Its two guards are the time layers `[-4,-3]` and
`[3,4]`. A third lowering may act in the middle layer `[-1/2,1/2]`.
Only the initial field needs quantitative regularity on the full block.
-/

@[expose] public section

open Real Set Metric

namespace FPP3

/-- Numerical separation of the block, pin and error scales. -/
structure PortalScale (W : ℚ) (H ε ζ Λ θ : ℝ) : Prop where
  eps_pos : 0 < ε
  eps_le : ε ≤ 1
  radius_pos : 0 < Λ
  radius_le : Λ ≤ ε / 10^15
  slack_pos : 0 < ζ
  slack_le : ζ ≤ Λ / 4
  theta_pos : 0 < θ
  theta_le : θ ≤ Λ
  error_ge : 1 ≤ θ * H
  height : 128 ≤ H
  width : H^4 ≤ (W : ℝ)

/-- Correction estimate relative to the chosen spatial center. -/
def PortalRegular (X : RationalField) (W : ℚ) (z : BraidSpace) (H θ : ℝ) : Prop :=
  ∀ s t : ℚ, -W ≤ s → s < t → t ≤ W → ∀ x y : BraidSpace,
    |rationalError X s t x y| ≤
      θ * H * (1 + ((t : ℝ) - s)) ^ (1 / 4 : ℝ) *
        (1 + (dist x z + dist y z) / (W : ℝ)^2)

/-- A local lowering from the old field to a fast version of a unit layer. -/
structure PortalLowering (X Y : RationalField) (o : ℚ) (z : BraidSpace)
    (H ε ζ Λ : ℝ) : Prop where
  old : RegularField X
  new : RegularField Y
  mono : FieldLe Y X
  time : SameTimeExterior (o : ℝ) ((o + 1 : ℚ) : ℝ) X Y
  space : SameSpatialActions (ball z √(Λ * H))ᶜ X Y
  price : rationalCost Y o (o + 1) z z ≤ -H
  fast : translateRational 0 z Y ∉ fastFailure o H ε ζ

/-- Two successive lowerings with the same center, first on the left and then
on the right. -/
structure PortalGuards (X X₁ Y : RationalField) (W : ℚ) (z : BraidSpace)
    (H ε ζ Λ θ : ℝ) : Prop where
  scale : PortalScale W H ε ζ Λ θ
  reg : PortalRegular X W z H θ
  left : PortalLowering X X₁ (-4) z H ε ζ Λ
  right : PortalLowering X₁ Y 3 z H ε ζ Λ

end FPP3
