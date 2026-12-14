module

public import FPP3.Prism.AxialTurn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Transverse effects of axial rotations

Matching the deviations of the two axes cancels the leading transverse
translation at the visit. The remaining mismatch is quadratic in the
larger sine.
-/

public section

open IsotropicVariance IsotropicVariance.Paper IsotropicVariance.Paper.Proofs Real

namespace FPP3

variable {c d w v s t n : ℝ}

theorem small_sine_cosine (hw : |w| ≤ s) (hs : s ≤ 1 / 2) :
    ∃ c : ℝ, c ^ 2 + w ^ 2 = 1 ∧ 1 - s ^ 2 ≤ c ∧ c ≤ 1 := by
  have hw' : w ^ 2 ≤ s ^ 2 := sq_le_sq.mpr (hw.trans (le_abs_self _))
  have hs' : s ^ 2 ≤ 1 / 4 := by nlinarith only [hs, (abs_nonneg w).trans hw]
  have h := sq_sqrt (show 0 ≤ 1 - w ^ 2 by linarith)
  have hc : 0 ≤ √(1 - w ^ 2) := sqrt_nonneg _
  have hu : √(1 - w ^ 2) ≤ 1 := sqrt_le_iff.mpr ⟨zero_le_one, by nlinarith⟩
  refine ⟨√(1 - w ^ 2), by linarith, ?_, hu⟩
  nlinarith only [h, hu, hc, hw']

private theorem dist_same_coordinate (i : Fin 2) (a b : ℝ) :
    dist (EuclideanSpace.single i a) (EuclideanSpace.single i b) = |a - b| :=
  (PiLp.dist_single_same 2 (fun _ => ℝ) i a b).trans (Real.dist_eq _ _)

theorem axialTurn_transverse (i : Fin 2) (z : ℝ) (h : c ^ 2 + w ^ 2 = 1)
    (hc : 1 - s ^ 2 ≤ c) (hc' : c ≤ 1) (hw : |w| ≤ s) (hs : s ≤ 1 / 2) :
    TransverseMotion (axialTurn i z h) (4 * s) := by
  have hp := (abs_nonneg w).trans hw
  have hs' : |c - 1| ≤ s := abs_le.mpr ⟨by nlinarith, by linarith⟩
  intro x y
  rw [axialTurn_tr, axialTurn_tr]
  refine (dist_add_add_le _ _ _ _).trans (add_le_add le_rfl ?_)
  rw [dist_same_coordinate, show (c - 1) * Pt.tr x i - w * (Pt.lon x - z) -
    ((c - 1) * Pt.tr y i - w * (Pt.lon y - z)) =
    (c - 1) * (Pt.tr x i - Pt.tr y i) - w * (Pt.lon x - Pt.lon y) by ring]
  refine (abs_sub _ _).trans ?_
  rw [abs_mul, abs_mul]
  have h₁ := mul_le_mul hs' (Labels.abs_tr_sub_le_dist x y i) (abs_nonneg _) hp
  have h₂ := mul_le_mul hw (lon_abs_le_dist x y) (abs_nonneg _) hp
  linarith only [h₁, h₂, mul_nonneg hp (dist_nonneg (x := x) (y := y))]

theorem matched_transverse (i : Fin 2) (h : c ^ 2 + w ^ 2 = 1)
    (h' : d ^ 2 + v ^ 2 = 1) (hc : 1 - s ^ 2 ≤ c) (hc' : c ≤ 1)
    (hd : 1 - s ^ 2 ≤ d) (hd' : d ≤ 1) (hw : |w| = s)
    (hmatch : w * t = v * (t - n)) {x : Pt 2} (hx : Pt.lon x = t)
    (hp : 0 ≤ w * Pt.tr x i) :
    dist (Pt.tr (axialTurn i 0 h x)) (Pt.tr (axialTurn i n h' x)) ≤
      4 * s * (w * Pt.tr x i / 4) := by
  rw [axialTurn_tr, axialTurn_tr, hx, sub_zero, hmatch, dist_add_left, dist_same_coordinate,
    sub_sub_sub_cancel_right, ← sub_mul, sub_sub_sub_cancel_right, abs_mul]
  have hcd : |c - d| ≤ s ^ 2 := abs_sub_le_iff.mpr ⟨by linarith, by linarith⟩
  have hh : s * |Pt.tr x i| = w * Pt.tr x i := by
    rw [← hw, ← abs_mul, abs_of_nonneg hp]
  exact (mul_le_mul_of_nonneg_right hcd (abs_nonneg _)).trans_eq (by
    rw [sq, mul_assoc, hh]
    ring)

end FPP3
