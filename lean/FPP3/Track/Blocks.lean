module

public import FPP3.Track.Axis
public import FPP3.Slots.TrackMeas
public import FPP3.Braids.TranslateRoute
public import FPP3.Braids.RationalRestriction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Re-centering and restricting the successive blocks
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ}

variable {X Y : RationalField} {x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ} {i : Fin M}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}
variable {p q : Fin (M+1) → BraidSpace} {G : Finset BraidSpace}
    {U V' : Fin M → RationalField} {f g : ℕ → BraidSpace}

def trackCenter (W : ℚ) (j : ℕ) : ℚ := trackTime W j + W

theorem track_left (W : ℚ) (j : ℕ) :
    -W + trackCenter W j = trackTime W j := by rw [trackCenter]; ring

theorem track_right (W : ℚ) (j : ℕ) :
    W + trackCenter W j = trackTime W (j+1) := by
  unfold trackCenter trackTime
  push_cast
  ring

noncomputable def trackBlocks (W : ℚ) (M : ℕ) (X : RationalField)
    (i : Fin M) : RationalField :=
  restrictRational (-(W:ℝ)) W (translateRational (trackCenter W i.val) 0 X)

theorem trackBlocks_measurable (W : ℚ) (M : ℕ) :
    Measurable (trackBlocks W M) :=
  .of_eval fun _ => (restrictRational_continuous _ _).measurable.comp
    (translateRational_continuous _ _).measurable

theorem track_restrict_cost (hw : 0 < W) (X : RationalField) (x y : BraidSpace) :
    rationalCost (restrictRational (-(W:ℝ)) W X) (-W) W x y =
      rationalCost X (-W) W x y := by
  have hh := neg_lt_self hw
  have hl : -(W:ℝ) ≤ stepStart (rationalStep (-W) W hh) := by
    change -(W:ℝ) ≤ ((-W:ℚ):ℝ)
    rw [Rat.cast_neg]
  have hr : stepEnd (rationalStep (-W) W hh) ≤ (W:ℝ) := le_rfl
  rw [rationalCost_apply _ hh,rationalCost_apply _ hh,restrictRational_eq hl hr]

theorem trackBlocks_cost (hw : 0 < W) (X : RationalField) (i : Fin M) (x y : BraidSpace) :
    rationalCost (trackBlocks W M X i) (-W) W x y =
      trackCost X W i.val (i.val+1) x y := by
  rw [trackBlocks,track_restrict_cost hw,translated_cost,track_left,track_right,
    add_zero,add_zero,trackCost]

end FPP3
