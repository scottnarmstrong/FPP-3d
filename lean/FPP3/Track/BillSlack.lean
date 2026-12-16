module

public import FPP3.Track.Bill
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A local slack inequality for every subchain of a nearly optimal path
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : ℕ}

variable {X Y : RationalField} {x y z : BraidSpace} {p q : ℕ → BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j l M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem trackBill_slack (hc : RationalComposes X) (hw : 0 < W)
    (hp : trackBill X W p M ≤ trackCost X W 0 M (p 0) (p M) + A)
    (hi : i ≤ k) (hj : k ≤ j) (hm : j ≤ M) :
    trackCost X W i k (p i) (p k) + trackCost X W k j (p k) (p j) ≤
      trackCost X W i j (p i) (p j) + A := by
  have h₀ := trackCost_triangle hc hw p (Nat.zero_le j) hm
  have h₁ := trackCost_triangle hc hw p (Nat.zero_le i) (hi.trans hj)
  have he := trackBill_bound hc hw p i
  have ha := trackBill_segment hc hw p hi
  have hb := trackBill_segment hc hw p hj
  have hf := trackBill_segment hc hw p hm
  linarith only [hp,h₀,h₁,he,ha,hb,hf]

/-- Every path in the grid comparison that is within three heights of a
one-height approximation satisfies this four-height inequality. -/
def TrackNear (X : RationalField) (W : ℚ) (M : ℕ) (H : ℝ)
    (p : ℕ → BraidSpace) : Prop :=
  p 0 = 0 ∧ p M = 0 ∧ trackBill X W p M ≤ trackCost X W 0 M 0 0 + 4*H

theorem TrackNear.slack (hp : TrackNear X W M H p) (hc : RationalComposes X)
    (hw : 0 < W) (hi : i ≤ k) (hj : k ≤ j) (hm : j ≤ M) :
    trackCost X W i k (p i) (p k) + trackCost X W k j (p k) (p j) ≤
      trackCost X W i j (p i) (p j) + 4*H :=
  trackBill_slack hc hw (by rw [hp.1,hp.2.1]; exact hp.2.2) hi hj hm

end FPP3
