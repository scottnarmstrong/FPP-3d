module

public import FPP3.Track.Chords
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two estimates on the rescaled length of a whole-block interval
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

theorem track_power_root (ha : 0 ≤ A) (hb : 0 ≤ B) (h : A ≤ B^22) :
    A ^ ((1:ℝ)/22) ≤ B := by
  refine (Real.rpow_le_rpow ha h (by norm_num : (0:ℝ) ≤ 1/22)).trans_eq ?_
  rw [← Real.rpow_natCast_mul hb]
  norm_num

theorem TrackScale.width_power (hs : TrackScale W M D r H) :
    (2*(W:ℝ))^((1:ℝ)/22) ≤ r := by
  refine track_power_root (by linarith [hs.pos]) (by linarith [hs.size]) ?_
  rw [hs.width]
  have hr : 2 ≤ r := by linarith [hs.size]
  have hp : (r:ℝ)^5 ≤ r^22 := pow_le_pow_right₀ (by linarith) (by decide)
  rw [pow_succ] at hp
  exact (by rw [mul_comm]; exact mul_le_mul_of_nonneg_left hr (by positivity) : 2*r^4 ≤ r^4*r).trans hp

theorem track_integer_gap (hi : i < j) : 1 ≤ (j:ℝ)-i := by
  have hh : (i:ℝ)+1 ≤ j := by exact_mod_cast hi
  linarith

theorem TrackScale.length (hs : TrackScale W M D r H)
    (hi : i < j) :
    1 ≤ trackTime W j - trackTime W i := by
  have he : 1 ≤ (trackTime W j:ℝ) - (trackTime W i:ℝ) := by
    rw [trackTime_length]
    exact one_le_mul_of_one_le_of_one_le (by linarith [hs.wide]) (track_integer_gap hi)
  exact_mod_cast he

theorem TrackScale.length_power (hs : TrackScale W M D r H)
    (hM : (M:ℝ) = D^22) (hi : i < j) (hj : j ≤ M) :
    ((trackTime W j:ℝ) - (trackTime W i:ℝ))^((1:ℝ)/22) ≤
      r * min ((j:ℝ)-i) D := by
  have h₀ := track_integer_gap hi
  have h₁ : 0 ≤ (j:ℝ)-i := by linarith
  have h₂ : (j:ℝ)-i ≤ D^22 := by
    rw [← hM]
    exact (sub_le_self _ (by positivity)).trans (by exact_mod_cast hj)
  have he : 0 ≤ 2*(W:ℝ) := by linarith [hs.pos]
  rw [trackTime_length,Real.mul_rpow he h₁]
  refine mul_le_mul hs.width_power (le_min ?_ (track_power_root h₁
    (by linarith [hs.budget]) h₂)) (by positivity) (by linarith [hs.size])
  exact (Real.rpow_le_rpow_of_exponent_le h₀
    (by norm_num : (1:ℝ)/22 ≤ 1)).trans_eq (Real.rpow_one _)

end FPP3
