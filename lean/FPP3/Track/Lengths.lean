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

theorem track_power_root (ha : 0 ≤ A) (hb : 0 ≤ B) (h : A^50 ≤ B^1099) :
    A ^ ((50:ℝ)/1099) ≤ B := by
  have hh := Real.rpow_le_rpow (pow_nonneg ha 50) h (by norm_num : (0:ℝ) ≤ 1/1099)
  rw [← Real.rpow_natCast_mul ha, ← Real.rpow_natCast_mul hb,
    show (↑(50:ℕ):ℝ) * (1/1099) = 50/1099 by norm_num,
    show (↑(1099:ℕ):ℝ) * (1/1099) = 1 by norm_num,Real.rpow_one] at hh
  exact hh

theorem TrackScale.width_power (hs : TrackScale W M D r H) :
    (2*(W:ℝ))^((50:ℝ)/1099) ≤ r := by
  have hr : 2 ≤ r := by linarith [hs.size]
  have hw : 2*(W:ℝ) ≤ r^5 := by
    rw [hs.width,pow_succ' r 4]
    exact mul_le_mul_of_nonneg_right hr (by positivity)
  have ht := Real.rpow_le_rpow (by linarith [hs.pos]) hw (by norm_num : (0:ℝ) ≤ 1/5)
  rw [← Real.rpow_natCast_mul (show 0 ≤ r by linarith),
    show (↑(5:ℕ):ℝ) * (1/5) = 1 by norm_num, Real.rpow_one] at ht
  exact (Real.rpow_le_rpow_of_exponent_le (by linarith [hs.wide])
    (by norm_num : (50:ℝ)/1099 ≤ 1/5)).trans ht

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
    (hM : (M:ℝ)^50 ≤ D^1099) (hi : i < j) (hj : j ≤ M) :
    ((trackTime W j:ℝ) - (trackTime W i:ℝ))^((50:ℝ)/1099) ≤
      r * min ((j:ℝ)-i) D := by
  have h₀ := track_integer_gap hi
  have h₁ : 0 ≤ (j:ℝ)-i := by linarith
  have h₂ : ((j:ℝ)-i)^50 ≤ D^1099 := by
    refine le_trans (pow_le_pow_left₀ h₁ ?_ _) hM
    exact (sub_le_self _ (by positivity)).trans (by exact_mod_cast hj)
  have he : 0 ≤ 2*(W:ℝ) := by linarith [hs.pos]
  rw [trackTime_length,Real.mul_rpow he h₁]
  refine mul_le_mul hs.width_power (le_min ?_ (track_power_root h₁
    (by linarith [hs.budget]) h₂)) (by positivity) (by linarith [hs.size])
  exact (Real.rpow_le_rpow_of_exponent_le h₀
    (by norm_num : (50:ℝ)/1099 ≤ 1)).trans_eq (Real.rpow_one _)

end FPP3
