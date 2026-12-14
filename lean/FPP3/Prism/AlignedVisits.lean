module

public import FPP3.Prism.Shape
import Mathlib.Tactic.Linarith

/-!
# Comparing visits on an aligned path

The first estimate is valid for any pair of visits, in either order.
The second quantifies the transverse error and the third bounds
backtracking in the depth coordinate.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs

namespace FPP3

variable {m : ℕ} {W c α s t : ℝ} {γ : RectifiableCurve (Pt m)}

theorem aligned_arc_length (h : Aligned γ W c α) (hc : 0 < c)
    (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
    γ.cumulativeLength t - γ.cumulativeLength s ≤
      max W (|Pt.lon (γ.toFun t) - Pt.lon (γ.toFun s)| / c) := by
  rcases le_total W (γ.cumulativeLength t - γ.cumulativeLength s) with hl|hl
  · exact le_max_of_le_right ((le_div_iff₀' hc).mpr
      ((h s t hs hst ht hl).1.trans (le_abs_self _)))
  exact le_max_of_le_left hl

theorem aligned_dist (h : Aligned γ W c α) (hc : 0 < c)
    (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) :
    dist (γ.toFun s) (γ.toFun t) ≤
      max W (|Pt.lon (γ.toFun t) - Pt.lon (γ.toFun s)| / c) := by
  rcases le_total s t with hst|hts
  · exact (dist_le_arc γ hs.1 hst ht.2).trans (aligned_arc_length h hc hs.1 hst ht.2)
  rw [dist_comm, abs_sub_comm]
  exact (dist_le_arc γ ht.1 hts hs.2).trans (aligned_arc_length h hc ht.1 hts hs.2)

theorem aligned_transverse (h : Aligned γ W c α) (hc : 0 < c) (hα : 0 ≤ α)
    (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
    ‖Pt.tr (γ.toFun t) - Pt.tr (γ.toFun s)‖ ≤
      max W (α * ((Pt.lon (γ.toFun t) - Pt.lon (γ.toFun s)) / c)) := by
  rcases le_total W (γ.cumulativeLength t - γ.cumulativeLength s) with hl|hl
  · have hh := h s t hs hst ht hl
    exact le_max_of_le_right (hh.2.trans
      (mul_le_mul_of_nonneg_left ((le_div_iff₀' hc).mpr hh.1) hα))
  apply le_max_of_le_left
  rw [norm_sub_rev]
  refine le_trans ?_ ((dist_le_arc γ hs hst ht).trans hl)
  rw [dist_eq_norm]
  exact WithLp.norm_snd_le ℝ (γ.toFun s - γ.toFun t)

theorem aligned_backtrack (h : Aligned γ W c α) (hc : 0 < c)
    (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) (hW : 0 ≤ W) :
    Pt.lon (γ.toFun s) - Pt.lon (γ.toFun t) ≤ W := by
  rcases le_total W (γ.cumulativeLength t - γ.cumulativeLength s) with hl|hl
  · have hh := (mul_nonneg hc.le (hW.trans hl)).trans (h s t hs hst ht hl).1
    linarith
  have hh : |Pt.lon (γ.toFun s) - Pt.lon (γ.toFun t)| ≤ dist (γ.toFun s) (γ.toFun t) := by
    rw [dist_eq_norm]
    exact Profiles.abs_lon_le_norm (γ.toFun s - γ.toFun t)
  exact (le_abs_self _).trans (hh.trans ((dist_le_arc γ hs hst ht).trans hl))

theorem aligned_crossing_dist (h : Aligned γ W c α) (hc : 0 < c)
    (hs : s ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)))
    (ht : t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1))) :
    dist (crossingPoint Pt.lon γ s) (crossingPoint Pt.lon γ t) ≤ max W (|t - s| / c) := by
  have h₁ := depth_visits Pt.continuous_lon hs
  have h₂ := depth_visits Pt.continuous_lon ht
  have hh := aligned_dist h hc h₁.1 h₂.1
  unfold crossingPoint at *
  rwa [h₁.2.2.1, h₂.2.2.1] at hh

end FPP3
