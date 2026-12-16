module

public import FPP3.Track.Confinement
public import FPP3.Track.HalfKinetic
public import FPP3.Track.Descent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every near-optimal chain satisfies the midpoint bound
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

theorem TrackNear.balanced (hp : TrackNear X W M H p) (hc : RationalComposes X)
    (hs : TrackScale W M D r H) (he : TrackChords X W M D r) :
    TrackBalanced p M (8*r^3) := by
  intro i l hl hm
  have ha : i < i+l := by omega
  have hb : i+l < i+l+l := by omega
  have h₀ := hp.slack hc hs.width_pos ha.le hb.le hm
  have h₁ := (abs_le.mp (hp.chord hc hs he ha (hb.le.trans hm))).1
  have h₂ := (abs_le.mp (hp.chord hc hs he hb hm)).1
  have h₃ := (abs_le.mp (hp.chord hc hs he (ha.trans hb) hm)).2
  have hgap (i : ℕ) : ((i+l:ℕ):ℝ)-i = l := by rw [Nat.cast_add]; ring
  have hfull : ((i+l+l:ℕ):ℝ)-i = 2*(l:ℝ) := by push_cast; ring
  rw [hgap] at h₁ h₂
  rw [hfull] at h₃
  have hr : 0 < r := by linarith [hs.size]
  have hl' : 1 ≤ (l:ℝ) := by exact_mod_cast hl
  refine track_midpoint_length _ _ _ (by positivity)
    (track_half_kinetic hr hl' ?_)
  rw [← hs.width]
  have h₄ := hs.margin.trans (le_mul_of_one_le_right (sq_nonneg _) hl')
  linarith only [h₀,h₁,h₂,h₃,h₄]

theorem TrackNear.speed (hp : TrackNear X W M H p) (hc : RationalComposes X)
    (hs : TrackScale W M D r H) (he : TrackChords X W M D r)
    (hm : M = 2^m) (hr : 80*(m:ℝ) ≤ r) (hj : j < M) :
    dist (p j) (p (j+1)) ≤ (W:ℝ)/10 := by
  refine ((hp.balanced hc hs he).speed hm (hp.1.trans hp.2.1.symm) hj).trans ?_
  rw [hs.width]
  have hr' : 0 < r := by linarith [hs.size]
  linarith only [mul_le_mul_of_nonneg_right hr (by positivity : 0 ≤ r^3)]

end FPP3
