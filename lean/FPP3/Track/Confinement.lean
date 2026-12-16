module

public import FPP3.Track.Excursion
public import FPP3.Track.Coercive
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic box containing every competitive vertex
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : ℕ}

variable {X Y : RationalField} {x y z : BraidSpace} {p q : ℕ → BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j l M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem TrackNear.radius (hp : TrackNear X W M H p) (hc : RationalComposes X)
    (hs : TrackScale W M D r H) (he : TrackChords X W M D r) (hi : i ≤ M) :
    ‖p i‖ ≤ (W:ℝ)^2*√((M:ℝ)*D) := by
  have hw := hs.pos
  have hm : 0 < (M:ℝ) := by linarith [hs.blocks_real]
  have hd : 0 < D := by linarith [hs.budget]
  have hr : 0 < r := by linarith [hs.size]
  rcases (Nat.zero_le i).eq_or_lt with h | h
  · rw [← h,hp.1,norm_zero]
    positivity
  rcases hi.eq_or_lt with rfl | hi
  · rw [hp.2.1,norm_zero]
    positivity
  exact track_coercive (by positivity) hs.radius (by positivity) (by positivity)
    hs.coercive (hp.excursion hc hs he h hi)

theorem TrackNear.chord (hp : TrackNear X W M H p) (hc : RationalComposes X)
    (hs : TrackScale W M D r H) (he : TrackChords X W M D r)
    (hi : i < j) (hj : j ≤ M) :
    |trackCost X W i j (p i) (p j) - dist (p i) (p j) ^ 2 / (4*(W:ℝ)*((j:ℝ)-i))| ≤
      3 * r^2 * ((j:ℝ)-i) :=
  he.local_bound hs.pos hi hj
    ((hp.radius hc hs he (hi.le.trans hj)).trans hs.radius)
    ((hp.radius hc hs he hj).trans hs.radius)

end FPP3
