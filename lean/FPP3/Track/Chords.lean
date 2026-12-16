module

public import FPP3.Track.Scales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Errors on all intervals between block boundaries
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

/-- The factor `min (j-i) D` records precisely the two consequences needed
from the one-twenty-second power at long times. -/
def TrackChords (X : RationalField) (W : ℚ) (M : ℕ) (D r : ℝ) : Prop :=
  ∀ i j : ℕ, i < j → j ≤ M → ∀ x y : BraidSpace,
    |trackCost X W i j x y - dist x y ^ 2 / (4*(W:ℝ)*((j:ℝ)-i))| ≤
      r^2 * min ((j:ℝ)-i) D * (1 + (‖x‖+‖y‖) / ((W:ℝ)^2*(M:ℝ)))

theorem track_error_cost (X : RationalField) (W : ℚ) (i j : ℕ) (x y : BraidSpace) :
    rationalError X (trackTime W i) (trackTime W j) x y =
      trackCost X W i j x y - dist x y ^ 2 / (4*(W:ℝ)*((j:ℝ)-i)) := by
  rw [rationalError,trackCost,kinetic,trackTime_length]
  ring

theorem TrackChords.global_bound (he : TrackChords X W M D r)
    (hi : i < j) (hj : j ≤ M) (x y : BraidSpace) :
    |trackCost X W i j x y - dist x y ^ 2 / (4*(W:ℝ)*((j:ℝ)-i))| ≤
      r^2 * D * (1 + (‖x‖+‖y‖) / ((W:ℝ)^2*(M:ℝ))) :=
  (he i j hi hj x y).trans
    (mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (min_le_right _ _) (sq_nonneg _)) (by positivity))

theorem TrackChords.price (he : TrackChords X W M D r)
    (hM : 1 ≤ M) : |trackCost X W 0 M 0 0| ≤ r^2 * D := by
  simpa only [dist_self,zero_pow (by decide : 2 ≠ 0),zero_div,sub_zero,
    norm_zero,add_zero,mul_one] using he.global_bound hM le_rfl 0 0

theorem TrackChords.local_bound (he : TrackChords X W M D r)
    (hw : 0 < (W:ℝ)) (hi : i < j) (hj : j ≤ M)
    (hx : ‖x‖ ≤ (W:ℝ)^2*(M:ℝ)) (hy : ‖y‖ ≤ (W:ℝ)^2*(M:ℝ)) :
    |trackCost X W i j x y - dist x y ^ 2 / (4*(W:ℝ)*((j:ℝ)-i))| ≤
      3 * r^2 * ((j:ℝ)-i) := by
  have hm : 0 < M := lt_of_lt_of_le (Nat.zero_lt_of_lt hi) hj
  have hp : (i:ℝ) < j := by exact_mod_cast hi
  have hd : (‖x‖+‖y‖) / ((W:ℝ)^2*(M:ℝ)) ≤ 2 :=
    (div_le_iff₀ (by positivity)).mpr (by linarith only [hx,hy])
  refine (he i j hi hj x y).trans ?_
  rw [mul_assoc 3,mul_comm 3]
  exact mul_le_mul (mul_le_mul_of_nonneg_left (min_le_left _ _) (sq_nonneg _))
    (by linarith only [hd]) (by positivity)
    (mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hp.le))

end FPP3
