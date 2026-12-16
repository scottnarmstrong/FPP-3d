module

public import FPP3.Track.Chords
public import FPP3.Track.BillSlack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The kinetic cost of reaching a vertex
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

theorem TrackChords.lower (he : TrackChords X W M D r)
    (hw : 0 < (W:ℝ)) (hi : i < j) (hj : j ≤ M) (x y : BraidSpace) :
    dist x y ^ 2 / (4*(W:ℝ)*(M:ℝ)) ≤
      trackCost X W i j x y + r^2 * D * (1 + (‖x‖+‖y‖) / ((W:ℝ)^2*(M:ℝ))) := by
  have hp : (i:ℝ) < j := by exact_mod_cast hi
  have hq : (j:ℝ)-i ≤ M := (sub_le_self _ (by positivity)).trans (by exact_mod_cast hj)
  refine (div_le_div_of_nonneg_left (sq_nonneg _)
    (mul_pos (by positivity) (sub_pos.mpr hp))
    (mul_le_mul_of_nonneg_left hq (by positivity))).trans ?_
  linarith only [(abs_le.mp (he.global_bound hi hj x y)).1]

theorem TrackNear.excursion (hp : TrackNear X W M H p) (hc : RationalComposes X)
    (hs : TrackScale W M D r H) (he : TrackChords X W M D r)
    (hi : 0 < i) (hj : i < M) :
    ‖p i‖ ^ 2 / (4*(W:ℝ)*(M:ℝ)) ≤
      r^2 * D * (7 + 2*(‖p i‖ / ((W:ℝ)^2*(M:ℝ)))) := by
  have h₀ := hp.slack hc hs.width_pos hi.le hj.le le_rfl
  rw [hp.1,hp.2.1] at h₀
  have h₁ := he.lower hs.pos hi hj.le 0 (p i)
  have h₂ := he.lower hs.pos hj le_rfl (p i) 0
  rw [dist_zero_left,norm_zero,zero_add] at h₁
  rw [norm_zero,add_zero] at h₂
  have hw := hs.pos
  have h₃ : 0 ≤ dist (p i) 0 ^ 2 / (4*(W:ℝ)*(M:ℝ)) := by positivity
  have h₄ := (abs_le.mp (he.price hs.blocks)).2
  have h₅ := hs.margin.trans (le_mul_of_one_le_right (sq_nonneg _) hs.budget)
  linarith only [h₀,h₁,h₂,h₃,h₄,h₅]

end FPP3
