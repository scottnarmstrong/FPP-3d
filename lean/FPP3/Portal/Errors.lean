module

public import FPP3.Portal.Scales
public import FPP3.Braids.OrientedArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Global and local error bounds

At the block scale a small linear bound suffices even for distant endpoints.
Inside the ball of radius `W²` we retain a square root of the duration for
the repeated midpoint comparison.
-/

public section

open Real Set Metric

namespace FPP3

variable {X : RationalField} {W s t o : ℚ} {H ε ζ Λ θ u : ℝ} {x y z : BraidSpace}

private theorem portal_quarter_root {d : ℝ} (hd : 0 ≤ d) (hu : 1 ≤ u) (hd' : d ≤ 2 * u) :
    (1 + d) ^ (1 / 4 : ℝ) ≤ 2 * √u := by
  calc
    (1 + d) ^ (1 / 4 : ℝ) ≤ (1 + d) ^ (1 / 2 : ℝ) :=
      Real.rpow_le_rpow_of_exponent_le (le_add_of_nonneg_right hd) (by norm_num)
    _ = √(1 + d) := (Real.sqrt_eq_rpow _).symm
    _ ≤ 2 * √u := by
      apply le_of_sq_le_sq _ (by positivity)
      rw [Real.sq_sqrt (by positivity), mul_pow, Real.sq_sqrt (zero_le_one.trans hu)]
      linarith only [hu, hd']

theorem PortalRegular.rough (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hs : -W ≤ s) (hst : s < t) (ht : t ≤ W) (x y : BraidSpace) :
    |rationalError X s t x y| ≤ ((W : ℝ) + (dist x z + dist y z)) / 1000000 := by
  have hW := p.W_pos
  have hW' : (1 : ℝ) ≤ W := by linarith only [p.W_ge]
  have hd : 0 ≤ (t : ℝ) - s := sub_nonneg.mpr (by exact_mod_cast hst.le)
  have he : (t : ℝ) - s ≤ 2 * (W : ℝ) := by
    exact_mod_cast (show t - s ≤ 2 * W by linarith only [hs, ht])
  have ha := mul_le_mul p.theta_bound (portal_quarter_root hd hW' he)
    (by positivity) p.pos.le
  have hb := mul_le_mul_of_nonneg_right p.tiny (Real.sqrt_nonneg (W : ℝ))
  have hc : θ * H * (1 + ((t : ℝ) - s)) ^ (1 / 4 : ℝ) ≤ (W : ℝ) / 1000000 := by
    linarith only [ha, hb, p.sqrt_le, hW]
  refine (h _ _ hs hst ht x y).trans ?_
  calc
    _ ≤ (W : ℝ) / 1000000 * (1 + (dist x z + dist y z) / (W : ℝ)^2) :=
      mul_le_mul_of_nonneg_right hc (by positivity)
    _ = ((W : ℝ) + (dist x z + dist y z) / W) / 1000000 := by field_simp
    _ ≤ _ := div_le_div_of_nonneg_right
      (add_le_add_right (div_le_self (by positivity) hW') _) (by norm_num)

theorem PortalRegular.local_bound (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hs : -W ≤ s) (hst : s < t) (ht : t ≤ W) (hu : 1 ≤ u) (hd : (t : ℝ) - s ≤ 2 * u)
    (hx : dist x z ≤ (W : ℝ)^2) (hy : dist y z ≤ (W : ℝ)^2) :
    |rationalError X s t x y| ≤ 6 * (Λ * H) * √u := by
  have hW := p.W_pos
  have h₀ : 0 ≤ (t : ℝ) - s := sub_nonneg.mpr (by exact_mod_cast hst.le)
  have ha := mul_le_mul p.theta_bound (portal_quarter_root h₀ hu hd)
    (by positivity) p.pos.le
  have hb : 1 + (dist x z + dist y z) / (W : ℝ)^2 ≤ 3 := by
    have hh : (dist x z + dist y z) / (W : ℝ)^2 ≤ 2 :=
      (div_le_iff₀ (by positivity)).mpr (by linarith only [hx, hy])
    linarith only [hh]
  refine (h _ _ hs hst ht x y).trans ?_
  have hp := p.pos
  exact (mul_le_mul ha hb (by positivity) (by positivity)).trans_eq (by ring)

theorem PortalRegular.band (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hl : -4 ≤ o) (hr : o ≤ 3) :
    CylinderError X o (o + 1) z (3 * H) (6 * (Λ * H)) := by
  intro s t hs hst ht x y hx hy
  have hd : (t : ℝ) - s ≤ 2 * 1 := by
    exact_mod_cast (show t - s ≤ 2 * 1 by linarith only [hs, ht])
  simpa only [Real.sqrt_one, mul_one] using h.local_bound p
    (by linarith only [p.W_rat, hl, hs]) hst (by linarith only [p.W_rat, hr, ht]) le_rfl hd
    (hx.trans p.ball) (hy.trans p.ball)

theorem PortalRegular.center_cost (h : PortalRegular X W z H θ) (p : PortalScale W H ε ζ Λ θ)
    (hs : -4 ≤ s) (hst : s < t) (ht : t ≤ 4) :
    rationalCost X s t z z ≤ 12 * (Λ * H) := by
  have hd : (t : ℝ) - s ≤ 2 * 4 := by
    exact_mod_cast (show t - s ≤ 2 * 4 by linarith only [hs, ht])
  have hz : dist z z ≤ (W : ℝ)^2 := by rw [dist_self]; exact sq_nonneg _
  have hx := (abs_le.mp (h.local_bound p (by linarith only [p.W_rat, hs]) hst
    (by linarith only [p.W_rat, ht]) (by norm_num) hd hz hz)).2
  norm_num [rationalError, kinetic] at hx
  rw [show (4 : ℝ) = 2^2 by norm_num, Real.sqrt_sq (by norm_num)] at hx
  linarith only [hx]

end FPP3
