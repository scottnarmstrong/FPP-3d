module

public import FPP3.Portal.Errors
public import FPP3.Braids.ArcResidual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Displacement under bisection

A chord of duration `d` has a linear allowance for its overall speed and a
term of order `d^(3/4)` for the local error. The latter grows by at most
`7/4` under doubling, leaving room for the error at the midpoint.
-/

@[expose] public section

open Real Set Metric

namespace FPP3

noncomputable def portalMotion (M d : ℝ) : ℝ := 6 * d + 64 * √(M * d * √d)

variable {M d H ε ζ Λ θ : ℝ} {W : ℚ}

theorem portal_motion_double (hM : 0 ≤ M) (hd : 0 ≤ d) :
    portalMotion M (2 * d) + 16 * √(M * d * √d) ≤ 2 * portalMotion M d := by
  have ha : √(2 * d) ≤ 3 / 2 * √d := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [Real.sq_sqrt (by positivity), mul_pow, Real.sq_sqrt hd]
    linarith only [hd]
  have hb : √(M * (2 * d) * √(2 * d)) ≤ 7 / 4 * √(M * d * √d) := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [Real.sq_sqrt (by positivity), mul_pow, Real.sq_sqrt (by positivity)]
    linarith only [mul_le_mul_of_nonneg_left ha (show 0 ≤ M * d by positivity),
      show 0 ≤ M * d * √d by positivity]
  unfold portalMotion
  linarith only [hb]

theorem portal_motion_end (hM : 1 ≤ M) (hd : 0 ≤ d) (hu : d ≤ 32) :
    portalMotion M d ≤ 2000 * √M := by
  have ha : √d ≤ 8 := by
    apply le_of_sq_le_sq _ (by norm_num)
    rw [Real.sq_sqrt hd]
    linarith only [hu]
  have hb := mul_le_mul hu ha (Real.sqrt_nonneg d) (by norm_num : (0 : ℝ) ≤ 32)
  have hc : √(M * d * √d) ≤ 16 * √M := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [Real.sq_sqrt (by positivity), mul_pow, Real.sq_sqrt (by positivity)]
    linarith only [mul_le_mul_of_nonneg_left hb (zero_le_one.trans hM)]
  have he : 1 ≤ √M := by
    simpa only [Real.sqrt_one] using Real.sqrt_le_sqrt hM
  unfold portalMotion
  linarith only [hc, hu, he]

theorem PortalScale.motion_width (p : PortalScale W H ε ζ Λ θ)
    (hd : 1 ≤ d) (hu : d ≤ 2 * (W : ℝ)) :
    portalMotion (Λ * H) d ≤ (W : ℝ)^2 / 4 := by
  have hh := p.H_pos
  have hp := p.pos
  have h₁ : H ≤ H^2 := le_self_pow₀ (by linarith only [p.height]) (by decide)
  have h₂ : Λ * H ≤ H^2 := by linarith only [h₁, p.tiny, hp]
  have h₃ : √d ≤ d := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [Real.sq_sqrt (by positivity)]
    exact le_self_pow₀ hd (by decide)
  have h₄ : √(Λ * H * d * √d) ≤ H * d := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [Real.sq_sqrt (by positivity), mul_pow, mul_assoc, sq d]
    exact mul_le_mul h₂ (mul_le_mul_of_nonneg_left h₃ (by positivity)) (by positivity) (sq_nonneg _)
  have h₅ := mul_le_mul_of_nonneg_right p.large p.W_pos.le
  have h₆ := mul_le_mul_of_nonneg_left hu hh.le
  have h₇ := mul_le_mul_of_nonneg_left p.W_ge p.W_pos.le
  unfold portalMotion
  linarith only [h₄, h₅, h₆, h₇, hu, sq_nonneg (W : ℝ)]

variable {X : RationalField} {s t : ℚ} {x y z : BraidSpace}

theorem portal_arc_split (hc : RationalComposes X)
    (h : s < W ∧ W < t ∨ t < W ∧ W < s) (x y : BraidSpace) :
    (∀ m, arcCost X s t x y ≤ arcCost X s W x m + arcCost X W t m y) ∧
    ∃ m, arcCost X s t x y = arcCost X s W x m + arcCost X W t m y := by
  rcases h with ⟨hl, hr⟩ | ⟨hl, hr⟩
  · simp only [arcCost_ordered X (hl.trans hr).le, arcCost_ordered X hl.le,
      arcCost_ordered X hr.le, rationalCost_apply _ (hl.trans hr),
      rationalCost_apply _ hl, rationalCost_apply _ hr]
    exact hc s W t hl hr x y
  simp only [arcCost_comm X s t, arcCost_comm X s W, arcCost_comm X W t,
    arcCost_ordered X (hl.trans hr).le, arcCost_ordered X hl.le, arcCost_ordered X hr.le,
    rationalCost_apply _ (hl.trans hr), rationalCost_apply _ hl, rationalCost_apply _ hr]
  simpa only [add_comm] using hc t W s hl hr y x

theorem PortalRegular.rough_arc (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hs : s ∈ Icc (-W) W) (ht : t ∈ Icc (-W) W) (hst : s ≠ t) (x y : BraidSpace) :
    |arcError X s t x y| ≤ ((W : ℝ) + (dist x z + dist y z)) / 1000000 := by
  rcases lt_or_gt_of_ne hst with hl | hl
  · rw [arcError_ordered X hl.le]
    exact h.rough p hs.1 hl ht.2 x y
  rw [arcError_comm, arcError_ordered X hl.le, add_comm (dist x z)]
  exact h.rough p ht.1 hl hs.2 y x

theorem PortalRegular.local_arc (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hs : s ∈ Icc (-W) W) (ht : t ∈ Icc (-W) W) (hst : s ≠ t)
    (hd : 1 ≤ d) (hu : arcDuration s t ≤ 2 * d)
    (hx : dist x z ≤ (W : ℝ)^2) (hy : dist y z ≤ (W : ℝ)^2) :
    |arcError X s t x y| ≤ 6 * (Λ * H) * √d := by
  rcases lt_or_gt_of_ne hst with hl | hl
  · rw [arcError_ordered X hl.le]
    rw [arcDuration_ordered hl.le] at hu
    exact h.local_bound p hs.1 hl ht.2 hd hu hx hy
  rw [arcError_comm, arcError_ordered X hl.le]
  rw [arcDuration_comm, arcDuration_ordered hl.le] at hu
  exact h.local_bound p ht.1 hl hs.2 hd hu hy hx

end FPP3
