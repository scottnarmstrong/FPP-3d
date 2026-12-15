module

public import FPP3.Braids.GuideBlend
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joining two affine guide segments
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z x' y' : BraidSpace}
    {W Q η L₀ D₄ J σ : ℝ} {Φ : Bool → ℚ → BraidSpace} {x₀ y₀ z₀ : Bool → BraidSpace}


noncomputable def guideCorner (x z y : BraidSpace) (u : ℝ) : BraidSpace :=
  if u ≤ 1/2 then guideBlend x z (2*u) else guideBlend z y (2*u-1)

theorem guideCorner_left (hu : u ≤ 1/2) (x z y : BraidSpace) :
    guideCorner x z y u = guideBlend x z (2*u) :=
  ite_eq_left hu

theorem guideCorner_right (hu : 1/2 ≤ u) (x z y : BraidSpace) :
    guideCorner x z y u = guideBlend z y (2*u-1) := by
  rcases hu.eq_or_lt with he|hl
  · rw [← he,guideCorner_left le_rfl]
    norm_num [guideBlend]
  exact ite_eq_right hl.not_ge

theorem guideCorner_zero (x z y : BraidSpace) : guideCorner x z y 0 = x := by
  rw [guideCorner_left (by norm_num),mul_zero,guideBlend_zero]

theorem guideCorner_one (x z y : BraidSpace) : guideCorner x z y 1 = y := by
  rw [guideCorner_right (by norm_num),mul_one,show (2:ℝ)-1=1 by norm_num,guideBlend_one]

theorem guideCorner_range (hx : dist x z ≤ R) (hz : dist x' z ≤ R) (hy : dist y z ≤ R)
    (hu : 0 ≤ u) (hu' : u ≤ 1) : dist (guideCorner x x' y u) z ≤ R := by
  rcases le_total u (1/2) with hv|hv
  · rw [guideCorner_left hv]
    exact guideBlend_range hx hz (by linarith) (by linarith)
  rw [guideCorner_right hv]
  exact guideBlend_range hz hy (by linarith) (by linarith)

theorem guideCorner_speed (hx : dist x z ≤ R) (hy : dist z y ≤ R)
    (h : u ≤ v) : dist (guideCorner x z y u) (guideCorner x z y v) ≤ 2*R*(v-u) := by
  have hl (s t : ℝ) (hst : s ≤ t) (ht : t ≤ 1/2) :
      dist (guideCorner x z y s) (guideCorner x z y t) ≤ 2*R*(t-s) := by
    rw [guideCorner_left (hst.trans ht),guideCorner_left ht,guideBlend_distance _ _ (by linarith)]
    linarith only [mul_le_mul_of_nonneg_left hx (sub_nonneg.mpr hst)]
  have hr (s t : ℝ) (hst : s ≤ t) (hs : 1/2 ≤ s) :
      dist (guideCorner x z y s) (guideCorner x z y t) ≤ 2*R*(t-s) := by
    rw [guideCorner_right hs,guideCorner_right (hs.trans hst),
      guideBlend_distance _ _ (by linarith)]
    linarith only [mul_le_mul_of_nonneg_left hy (sub_nonneg.mpr hst)]
  rcases le_total (1/2) u with hu|hu
  · exact hr _ _ h hu
  rcases le_total v (1/2) with hv|hv
  · exact hl _ _ h hv
  refine (dist_triangle _ (guideCorner x z y (1/2)) _).trans ?_
  linarith only [hl _ _ hu le_rfl,hr _ _ hv le_rfl]

theorem guideCorner_separation {z' : BraidSpace}
    (hx : σ ≤ dist x x') (hz : σ ≤ dist z z') (hy : σ ≤ dist y y')
    (hi : 0 ≤ ⟪x-x',z-z'⟫) (hj : 0 ≤ ⟪z-z',y-y'⟫)
    (hu : 0 ≤ u) (hu' : u ≤ 1) :
    σ/2 ≤ dist (guideCorner x z y u) (guideCorner x' z' y' u) := by
  rcases le_total u (1/2) with hv|hv
  · rw [guideCorner_left hv,guideCorner_left hv]
    exact guideBlend_separation hx hz hi (by linarith) (by linarith)
  rw [guideCorner_right hv,guideCorner_right hv]
  exact guideBlend_separation hz hy hj (by linarith) (by linarith)

end FPP3
