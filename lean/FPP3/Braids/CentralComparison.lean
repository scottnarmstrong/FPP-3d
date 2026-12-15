module

public import FPP3.Braids.ConnectionUniform
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison of neighboring chords with a central pair of chords
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}

theorem small_cell_kinetic (hs : 0 < s) (hx : ‖x‖ ≤ scaleRadius s ρ)
    (hy : ‖y‖ ≤ scaleRadius s ρ) :
    kinetic s x y ≤ 2*s^ρ := by
  have hd : dist x y ≤ 2 * scaleRadius s ρ := by
    have hh := dist_triangle x 0 y
    rw [dist_zero_right,dist_zero_left] at hh
    linarith only [hh,hx,hy]
  rw [kinetic,div_le_iff₀ (by positivity)]
  exact (pow_le_pow_left₀ dist_nonneg hd 2).trans_eq (by rw [mul_pow,scaleRadius_sq hs]; ring)

theorem central_comparison (hc : RationalComposes X)
    (hd : d < a) (hh : a < h) (hl : h < l) (hb : l < b) (he : b < e)
    (h₁ : BallConnection X d a (scaleRadius ((b:ℝ)-a) ρ) D)
    (h₂ : BallConnection X a h (scaleRadius ((b:ℝ)-a) ρ) D)
    (h₃ : BallConnection X l b (scaleRadius ((b:ℝ)-a) ρ) D)
    (h₄ : BallConnection X b e (scaleRadius ((b:ℝ)-a) ρ) D)
    (h₅ : |rationalCost X d e 0 0| ≤ K)
    (h₆ : |rationalCost X h l 0 0| ≤ K) :
    WindowCorrection X (rationalStep a b (hh.trans (hl.trans hb)))
      (scaleRadius ((b:ℝ)-a) ρ) (K + 2*D + 2*((b:ℝ)-a)^ρ) := by
  have hab := hh.trans (hl.trans hb)
  intro x y hx hy
  have hs : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have hk := small_cell_kinetic hs hx hy
  have hk₀ : 0 ≤ kinetic ((b:ℝ)-a) x y := by unfold kinetic; positivity
  have hg := rationalCost_three hc hd hab he 0 0 x y
  have hu := rationalCost_three hc hh hl hb x y 0 0
  rw [← rationalError_apply, rationalError]
  exact abs_le.mpr ⟨by linarith only [hg,(h₁ x hx).2,(h₄ y hy).1,(abs_le.mp h₅).1,hk],
    by linarith only [hu,(h₂ x hx).1,(h₃ y hy).2,(abs_le.mp h₆).2,hk,hk₀]⟩

theorem central_tail (h : ScaledModel ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1) (hv : 0 ≤ v)
    (hab : a < b) (hs : 0 < s) (ht : (b:ℝ)-a ≤ 2*s) (hs' : s ≤ 1/2) :
    (ν : Measure RationalField).real
      {X | ¬ |rationalCost X a b 0 0| ≤ 2*s^ρ*v} ≤ 2*exp (-v) := by
  let i := rationalStep a b hab
  have hh : stepSize i ≤ 2*s := ht
  have hi := hh.trans (show 2*s ≤ 1 by linarith)
  have he : (stepSize i)^ρ ≤ 2*s^ρ := by
    refine (Real.rpow_le_rpow (stepSize_pos i).le hh hρ.le).trans ?_
    rw [Real.mul_rpow (by norm_num) hs.le]
    exact mul_le_mul_of_nonneg_right ((Real.rpow_le_rpow_of_exponent_le
      (by norm_num : (1:ℝ) ≤ 2) hr).trans_eq (Real.rpow_one 2)) (by positivity)
  refine (measureReal_mono ?_).trans (h.point_tail hi 0 0 hv)
  intro X hX
  have he' : rationalCorrection i X (0,0) = rationalCost X a b 0 0 := by
    rw [rationalCost_apply _ hab]
    simp [rationalCorrection,kinetic,i]
  change (stepSize i)^ρ * v ≤ |rationalCorrection i X (0,0)|
  rw [he']
  exact (mul_le_mul_of_nonneg_right he hv).trans (le_of_not_ge hX)

theorem connectionPrice_bound (hρ : 0 < ρ) (hv : 0 ≤ v) (hs : 0 < s) :
    connectionPrice s ρ v ≤ s^ρ * (4*64 + v + 16) * dyadicSeries ρ := by
  have hh := zero_le_one.trans (dyadicSeries_one hρ)
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
    (Real.rpow_le_rpow (by positivity) (show s/8 ≤ s by linarith) hρ.le)
    (by positivity)) hh

end FPP3
