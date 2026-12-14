module

public import FPP3.Prism.MotionCuts
public import IsotropicVariance.Paper.Proofs.Localization.Frame
import Mathlib.Tactic.Linarith

/-!
# Bounding the joining segment by the length removed

Only a lower bound on each removed arclength is needed. The transverse
errors are small multiples of those same lengths.
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs

namespace FPP3

def TransverseMotion (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (η : ℝ) : Prop :=
  ∀ x y, dist (Pt.tr (g x)) (Pt.tr (g y)) ≤ dist (Pt.tr x) (Pt.tr y) + η * dist x y

variable {γ : RectifiableCurve (Pt 2)} {g h : Pt 2 ≃ᵃⁱ[ℝ] Pt 2}
  {W c δ η p t G l r : ℝ}

theorem moved_transverse_bound (hal : Aligned γ W c δ) (hg : TransverseMotion g η)
    (hη : 0 ≤ η) (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ 1)
    (hW : W ≤ γ.cumulativeLength r - γ.cumulativeLength l) :
    dist (Pt.tr (g (γ.toFun l))) (Pt.tr (g (γ.toFun r))) ≤
      (δ + η) * (γ.cumulativeLength r - γ.cumulativeLength l) := by
  refine (hg _ _).trans ?_
  rw [add_mul, dist_comm (Pt.tr _), dist_eq_norm (Pt.tr _)]
  exact add_le_add (hal l r hl hlr hr hW).2
    (mul_le_mul_of_nonneg_left (dist_le_arc γ hl hlr hr) hη)

theorem bridge_length (hal : Aligned γ W c δ)
    (hg : TransverseMotion g η) (hh : TransverseMotion h η) (hη : 0 ≤ η)
    (hl : 0 ≤ l) (hlp : l ≤ p) (hpr : p ≤ r) (hr : r ≤ 1)
    (hdL : Pt.lon (g (γ.toFun l)) = t - 2) (hdR : Pt.lon (h (γ.toFun r)) = t + 2)
    (hW : W ≤ G) (hL : G ≤ γ.cumulativeLength p - γ.cumulativeLength l)
    (hR : G ≤ γ.cumulativeLength r - γ.cumulativeLength p)
    (hy : dist (Pt.tr (g (γ.toFun p))) (Pt.tr (h (γ.toFun p))) ≤ η * G) :
    dist (g (γ.toFun l)) (h (γ.toFun r)) ≤
      4 + (δ + 2 * η) * (γ.cumulativeLength r - γ.cumulativeLength l) := by
  have hleft := moved_transverse_bound hal hg hη hl hlp (hpr.trans hr) (hW.trans hL)
  have hright := moved_transverse_bound hal hh hη (hl.trans hlp) hpr hr (hW.trans hR)
  have hlen := hL.trans (sub_le_sub_right (γ.monotone_cumulativeLength hpr) _)
  have htr := (dist_triangle (Pt.tr (g (γ.toFun l))) (Pt.tr (g (γ.toFun p)))
    (Pt.tr (h (γ.toFun r)))).trans (add_le_add hleft
      ((dist_triangle _ _ _).trans (add_le_add hy hright)))
  rw [dist_eq_norm]
  refine (Localization.Pt.lon_tr_norm_le _).trans ?_
  rw [Pt.lon_sub, Pt.tr_sub, hdL, hdR, show t - 2 - (t + 2) = -4 by ring,
    abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 4), ← dist_eq_norm]
  linarith only [htr, mul_le_mul_of_nonneg_left hlen hη]

theorem bridge_cost {a b L d : ℝ} (hb : 0 ≤ b) (ha : 0 ≤ a)
    (hG : 0 ≤ G) (hbig : 16 * b ≤ a * G) (hs : b * (δ + 2 * η) ≤ a / 4)
    (hL : 2 * G ≤ L) (hd : d ≤ 4 + (δ + 2 * η) * L) :
    b * d + a * G ≤ a * L := by
  have h₀ : 0 ≤ L := (mul_nonneg two_pos.le hG).trans hL
  linarith only [mul_le_mul_of_nonneg_left hd hb, hbig,
    mul_le_mul_of_nonneg_right hs h₀, mul_le_mul_of_nonneg_left hL ha, mul_nonneg ha hG]

end FPP3
