module

public import FPP3.Braids.ConnectionTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing kinetic and random costs of the connection increments
-/

@[expose] public section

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

theorem dyadicSize_half (n : ℕ) : dyadicSize (n+1) = dyadicSize n / 2 := by
  rw [dyadicSize,dyadicSize,pow_succ,mul_inv,div_eq_mul_inv]

theorem connection_distance (hW : 0 ≤ W) (hx : dist p x ≤ W*dyadicSize n)
    (hy : dist p y ≤ W*dyadicSize (n+1)) :
    dist x y ≤ 2*W*dyadicSize n := by
  rw [dyadicSize_half] at hy
  rw [dist_comm p x] at hx
  linarith only [dist_triangle x p y,hx,hy,mul_nonneg hW (dyadicSize_pos n).le]

theorem connection_kinetic (ht : 0 < t)
    (hB : W^2 ≤ B * (t * t^ρ)) (hd : dist x y ≤ 2*W*dyadicSize n) :
    kinetic (t*dyadicSize (n+1)) x y ≤ t^ρ * (4*B) * dyadicSize n := by
  have hh := dyadicSize_pos n
  rw [kinetic,dyadicSize_half,div_le_iff₀ (by positivity)]
  refine (pow_le_pow_left₀ dist_nonneg hd 2).trans ?_
  linarith only [mul_le_mul_of_nonneg_right hB (sq_nonneg (dyadicSize n))]

noncomputable def connectionIncrement (t ρ v B : ℝ) (n : ℕ) : ℝ :=
  t^ρ * (4*B + v + 16) * (((n:ℝ)+1) * (dyadicRatio ρ)^n)

theorem connection_increment (hρ : 0 < ρ) (hr : ρ ≤ 1) (ht : 0 < t)
    (hi : stepSize i = t * dyadicSize (n+1))
    (hB : W^2 ≤ B * (t * t^ρ)) (hv : 0 ≤ v)
    (hd : dist x y ≤ 2*W*dyadicSize n)
    (he : |rationalCorrection i X (x,y)| ≤ connectionThreshold ρ v i n) :
    X i (x,y) ≤ connectionIncrement t ρ v B n := by
  have hB' : 0 ≤ B := nonneg_of_mul_nonneg_left ((sq_nonneg W).trans hB) (by positivity)
  have hh : dyadicSize n ≤ ((n:ℝ)+1) * (dyadicRatio ρ)^n := by
    rw [← dyadicSize_factor]
    have hq := dyadicSize_pos n
    refine le_trans ?_ (le_mul_of_one_le_left (by positivity) (by simp))
    exact (Real.rpow_one _).symm.trans_le
      (Real.rpow_le_rpow_of_exponent_ge hq (dyadicSize_le n) hr)
  have hk := (connection_kinetic ht hB hd).trans
    (mul_le_mul_of_nonneg_left hh (by positivity))
  have hf := (le_abs_self _).trans he
  change X i (x,y) - kinetic (stepSize i) x y ≤
    (stepSize i)^ρ * (v + 16 * ((n:ℝ)+1)) at hf
  rw [hi,Real.mul_rpow ht.le (dyadicSize_pos _).le,mul_assoc] at hf
  have hu := hf.trans (mul_le_mul_of_nonneg_left (connection_budget ρ hρ n hv)
    (Real.rpow_nonneg ht.le ρ))
  unfold connectionIncrement
  linarith only [hk,hu]

noncomputable def connectionTotal (t ρ v B : ℝ) : ℝ :=
  t^ρ * (4*B + v + 16) * dyadicSeries ρ

theorem connection_sum (ht : 0 < t) (hρ : 0 < ρ) (hv : 0 ≤ v) (hB : 0 ≤ B) (N : ℕ) :
    ∑ n ∈ Finset.range N, connectionIncrement t ρ v B n ≤ connectionTotal t ρ v B := by
  have hr := dyadicRatio_pos ρ
  unfold connectionIncrement connectionTotal dyadicSeries
  rw [← Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left
    ((dyadic_summable hρ).sum_le_tsum _ (fun n _ => by positivity)) (by positivity)

end FPP3
