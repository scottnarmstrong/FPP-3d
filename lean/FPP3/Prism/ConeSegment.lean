module

public import FPP3.Prism.Cone
public import IsotropicVariance.Infra.Curves.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Chord replacement preserves the cone restriction

Both depth and remaining length vary linearly on a segment. It is
enough to verify the two allowances at the endpoints.
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Infra.Curves

namespace FPP3

noncomputable def chord (x y : Pt 2) : RectifiableCurve (Pt 2) :=
  (Infra.Curves.segment x y).toRectifiable

theorem chord_apply (x y : Pt 2) (t : ℝ) : (chord x y).toFun t = x + t • (y - x) := rfl

theorem chord_start (x y : Pt 2) : (chord x y).toFun 0 = x := by simp [chord_apply]
theorem chord_end (x y : Pt 2) : (chord x y).toFun 1 = y := by simp [chord_apply]

theorem chord_length (x y : Pt 2) : (chord x y).length.toReal = dist x y := by
  rw [chord, rectifiable_length_segment, ← edist_eq_enorm_sub, edist_dist,
    ENNReal.toReal_ofReal dist_nonneg, dist_comm]

theorem chord_cost {ρ : Pt 2 → ℝ} {b : ℝ} (hb : ∀ z, ρ z ≤ b) (hb' : 0 ≤ b) (x y : Pt 2) :
    pathCost ρ (chord x y) ≤ b * dist x y := by
  have hh := ENNReal.toReal_mono
    (ENNReal.mul_ne_top ENNReal.ofReal_ne_top (chord x y).length_ne_top)
    ((chord x y).cost_le_mul_length (fun z => ENNReal.ofReal_le_ofReal (hb z)))
  rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal hb', chord_length] at hh
  exact hh

theorem chord_remaining (x y : Pt 2) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    remainingLength (chord x y) t = (1 - t) * dist x y := by
  have h₁ := dist_le_arc (chord x y) le_rfl ht.1 ht.2
  have h₂ := dist_le_arc (chord x y) ht.1 ht.2 le_rfl
  have hs : dist x ((chord x y).toFun t) = t * dist x y := by
    rw [chord_apply, dist_comm, dist_eq_norm, add_sub_cancel_left, norm_smul,
      Real.norm_eq_abs, abs_of_nonneg ht.1, ← dist_eq_norm, dist_comm]
  have he : dist ((chord x y).toFun t) y = (1 - t) * dist x y := by
    rw [chord_apply, dist_comm, dist_eq_norm, sub_add_eq_sub_sub,
      show y - x - t • (y - x) = (1 - t) • (y - x) by rw [sub_smul, one_smul],
      norm_smul, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr ht.2), ← dist_eq_norm, dist_comm]
  rw [chord_start, hs, RectifiableCurve.cumulativeLength_of_nonpos _ le_rfl] at h₁
  rw [chord_end, he, RectifiableCurve.cumulativeLength_of_one_le _ le_rfl] at h₂
  unfold remainingLength
  exact le_antisymm (by linarith only [h₁, chord_length x y]) h₂

theorem coneArc_chord {d W L R : ℝ} {x y : Pt 2}
    (hx : coneAllowance d W L x (dist x y + R)) (hy : coneAllowance d W L y R) :
    ConeArc d W L (chord x y) R := by
  intro t ht
  rw [chord_remaining _ _ ht, chord_apply]
  unfold coneAllowance
  rw [Pt.lon_add, Pt.lon_smul, Pt.lon_sub]
  constructor
  · linarith only [mul_le_mul_of_nonneg_left hx.1 (sub_nonneg.mpr ht.2),
      mul_le_mul_of_nonneg_left hy.1 ht.1]
  linarith only [mul_le_mul_of_nonneg_left hx.2 (sub_nonneg.mpr ht.2),
    mul_le_mul_of_nonneg_left hy.2 ht.1]

theorem conePath_chord {W L : ℝ} {y : Pt 2} (hW : 0 ≤ W) (hL : 0 ≤ L)
    (hd : 0 ≤ Pt.lon y) (hy : ‖y‖ ≤ L * (Pt.lon y + 2 * W)) :
    ConePath W L y (chord 0 y) := by
  refine ⟨chord_start _ _, chord_end _ _, coneArc_chord ?_ ?_⟩
  · rw [coneAllowance, Pt.lon_zero, dist_zero_left, add_zero, sub_zero]
    exact ⟨by linarith, hy⟩
  exact ⟨by linarith, by rw [sub_self, zero_add]; positivity⟩

end FPP3
