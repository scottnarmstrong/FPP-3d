module

public import FPP3.Portal.Motion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The midpoint of an old minimizing chord

First exclude a remote midpoint with the global bound. Then the local
corrections control the deviation from linear interpolation on this chord.
-/

public section

open Real Set Metric

namespace FPP3

variable {X : RationalField} {W s l t : ℚ} {H ε ζ Λ θ d : ℝ} {x y m z : BraidSpace}

private theorem portal_midpoint_confined {B : ℝ} (hB : 1000000 ≤ B)
    (hd : 1 ≤ d) (hu : d ≤ B) (hx : dist x z ≤ B^2 / 4) (hy : dist y z ≤ B^2)
    (hxy : dist x y ≤ B^2 / 4)
    (he : (2 * dist x m - dist x y)^2 ≤
      4 * d * ((3 * B + 2 * (dist x z + dist m z + dist y z)) / 1000000)) :
    dist m z ≤ B^2 := by
  by_contra! h
  have hm : 0 < dist m z := (sq_nonneg _).trans_lt h
  have hB' : 1000000 * B ≤ B^2 := by
    rw [sq]
    exact mul_le_mul_of_nonneg_right hB (by linarith only [hB])
  have h₁ : dist m z ≤ 2 * dist x m - dist x y := by
    have hh := dist_triangle m x z
    rw [dist_comm m x] at hh
    linarith only [h, hx, hxy, hh, hm]
  have h₂ : (3 * B + 2 * (dist x z + dist m z + dist y z)) / 1000000 ≤ dist m z := by
    linarith only [hx, hy, h, hB', hB]
  have h₃ := (pow_le_pow_left₀ hm.le h₁ 2).trans
    (he.trans (mul_le_mul_of_nonneg_left h₂ (by positivity)))
  rw [sq] at h₃
  have h₄ := le_of_mul_le_mul_right h₃ hm
  linarith only [h, hu, h₄, hB, hB']

theorem PortalScale.visit_width (p : PortalScale W H ε ζ Λ θ)
    (hx : dist x z ≤ 2 * √(Λ * H)) : dist x z ≤ (W : ℝ)^2 / 4 := by
  linarith only [hx, p.radius, p.ball, p.H_pos]

theorem PortalRegular.midpoint (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hs : s ∈ Icc (-W) W) (hl : l ∈ Icc (-W) W) (ht : t ∈ Icc (-W) W)
    (ho : s < l ∧ l < t ∨ t < l ∧ l < s) (hd : 1 ≤ d) (hu : d ≤ W)
    (h₁ : arcDuration s l = d) (h₂ : arcDuration l t = d) (h₃ : arcDuration s t = 2 * d)
    (hx : dist x z ≤ 2 * √(Λ * H)) (hxy : dist x y ≤ portalMotion (Λ * H) (2 * d))
    (hm : arcCost X s t x y = arcCost X s l x m + arcCost X l t m y) :
    dist x m ≤ portalMotion (Λ * H) d := by
  obtain ⟨hsl, hlt, hst⟩ : s ≠ l ∧ l ≠ t ∧ s ≠ t := by
    rcases ho with ⟨ha, hb⟩ | ⟨ha, hb⟩
    · exact ⟨ha.ne, hb.ne, (ha.trans hb).ne⟩
    exact ⟨hb.ne', ha.ne', (ha.trans hb).ne'⟩
  have hxy' := hxy.trans (p.motion_width (by linarith only [hd]) (by linarith only [hu]))
  have hx' := p.visit_width hx
  have hy : dist y z ≤ (W : ℝ)^2 := by
    have hh := dist_triangle y x z
    rw [dist_comm y x] at hh
    linarith only [hh, hxy', hx', sq_nonneg (W : ℝ)]
  have he := kinetic_midpoint_residual (zero_lt_one.trans_le hd) x m y
  have hm' : dist m z ≤ (W : ℝ)^2 := by
    have ha := (abs_le.mp (h.rough_arc p hs hl hsl x m)).1
    have hb := (abs_le.mp (h.rough_arc p hl ht hlt m y)).1
    have hc := (abs_le.mp (h.rough_arc p hs ht hst x y)).2
    rw [arcError, h₁] at ha
    rw [arcError, h₂] at hb
    rw [arcError, h₃] at hc
    apply portal_midpoint_confined p.W_ge hd hu hx' hy hxy'
    refine he.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
    linarith only [ha, hb, hc, hm]
  have hx'' : dist x z ≤ (W : ℝ)^2 := by linarith only [hx', sq_nonneg (W : ℝ)]
  have ha := (abs_le.mp (h.local_arc p hs hl hsl hd (by linarith only [h₁, hd]) hx'' hm')).1
  have hb := (abs_le.mp (h.local_arc p hl ht hlt hd (by linarith only [h₂, hd]) hm' hy)).1
  have hc := (abs_le.mp (h.local_arc p hs ht hst hd h₃.le hx'' hy)).2
  rw [arcError, h₁] at ha
  rw [arcError, h₂] at hb
  rw [arcError, h₃] at hc
  have hf : kinetic d x m + kinetic d m y - kinetic (2 * d) x y ≤ 18 * (Λ * H) * √d := by
    linarith only [ha, hb, hc, hm]
  have hp := p.pos
  have hg : 2 * dist x m - dist x y ≤ 16 * √(Λ * H * d * √d) := by
    refine le_of_sq_le_sq (he.trans ?_) (by positivity)
    rw [mul_pow, Real.sq_sqrt (by positivity)]
    have hh := mul_le_mul_of_nonneg_left hf (show 0 ≤ 4 * d by positivity)
    linarith only [hh, show 0 ≤ Λ * H * d * √d by positivity]
  linarith only [hg, hxy, portal_motion_double hp.le (zero_le_one.trans hd)]

end FPP3
