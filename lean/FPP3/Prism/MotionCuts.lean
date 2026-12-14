module

public import FPP3.Prism.MotionTail
import Mathlib.Tactic.Linarith

/-!
# Cutting at a plane after a rigid motion

At the original visit the moved path overshoots by at least G. A cut
on the moved path therefore removes at least G units of length. On
the direction event this guarantees that the retained arc clears
the same plane in both coordinate systems.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Infra.Curves

namespace FPP3

theorem lastDepth_ge_of_reached {E : Type*} [MetricSpace E] {d : E → ℝ}
    {γ : RectifiableCurve E} {s t : ℝ} (hd : Continuous d)
    (hs : s ∈ Icc (d (γ.toFun 0)) (d (γ.toFun 1)))
    (ht : t ∈ Icc (0 : ℝ) 1) (h : d (γ.toFun t) ≤ s) : t ≤ lastDepth d γ s := by
  obtain ⟨u, hu, he⟩ := intermediate_value_Icc ht.2
    (hd.comp_continuousOn (γ.continuousOn.mono (Icc_subset_Icc ht.1 le_rfl)))
    (show s ∈ Icc (d (γ.toFun t)) (d (γ.toFun 1)) from ⟨h, hs.2⟩)
  exact hu.1.trans ((depth_visits hd hs).2.2.2.2 u ⟨ht.1.trans hu.1, hu.2⟩ he).2

variable {γ : RectifiableCurve (Pt 2)} {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2}
  {W c δ p t G : ℝ}

theorem motion_depth_change (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2)
    {l r : ℝ} (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ 1) :
    |Pt.lon (g (γ.toFun l)) - Pt.lon (g (γ.toFun r))| ≤
      γ.cumulativeLength r - γ.cumulativeLength l := by
  have hh := lon_abs_le_dist (g (γ.toFun l)) (g (γ.toFun r))
  rw [g.dist_map] at hh
  exact hh.trans (dist_le_arc γ hl hlr hr)

theorem motion_left_cut (hal : Aligned γ W c δ) (hp : p ∈ Icc (0 : ℝ) 1)
    (ht : Pt.lon (γ.toFun p) = t) (hW : W ≤ G) (hc : 0 < c) (hG : 0 ≤ G)
    (hgap : 2 ≤ c * G)
    (hcross : t - 2 ∈ Icc (Pt.lon (g (γ.toFun 0))) (Pt.lon (g (γ.toFun 1))))
    (hshift : t + G ≤ Pt.lon (g (γ.toFun p))) :
    ∃ (l : ℝ) (hl : l ∈ Icc (0 : ℝ) 1), l ≤ p ∧
      Pt.lon (g (γ.toFun l)) = t - 2 ∧ G ≤ γ.cumulativeLength p - γ.cumulativeLength l ∧
      MotionPiece 1 t g (γ.subcurve 0 l le_rfl hl.1 hl.2) := by
  let d := Pt.lon ∘ g
  have hd : Continuous d := Pt.continuous_lon.comp g.continuous
  let l := firstDepth d γ (t - 2)
  have hh := depth_visits (γ := γ) hd hcross
  have hl : l ∈ Icc (0 : ℝ) 1 := hh.1
  have hlp : l ≤ p := firstDepth_le_of_reached hd hcross hp
    (show t - 2 ≤ Pt.lon (g (γ.toFun p)) by linarith)
  have he : Pt.lon (g (γ.toFun l)) = t - 2 := hh.2.2.1
  have hlen : G ≤ γ.cumulativeLength p - γ.cumulativeLength l := by
    have hu := (abs_le.mp (motion_depth_change (γ := γ) g hl.1 hlp hp.2)).1
    linarith only [hu, he, hshift]
  refine ⟨l, hl, hlp, he, hlen, ?_⟩
  rw [MotionPiece, one_mul]
  constructor
  · intro q hq
    have hu := subParam_mapsTo hl.1 hq
    have hlen' := hlen.trans (sub_le_sub_left (γ.monotone_cumulativeLength hu.2) _)
    have hlong := (hal _ p hu.1 (hu.2.trans hlp) hp.2 (hW.trans hlen')).1
    have hh' := hgap.trans ((mul_le_mul_of_nonneg_left hlen' hc.le).trans hlong)
    rw [ht] at hh'
    exact clearance_left (le_sub_comm.mp hh')
  intro q hq
  exact clearance_left (depth_le_before_first (d := d) (γ := γ) hd hcross (subParam_mapsTo hl.1 hq))

theorem motion_right_cut (hal : Aligned γ W c δ) (hp : p ∈ Icc (0 : ℝ) 1)
    (ht : Pt.lon (γ.toFun p) = t) (hW : W ≤ G) (hc : 0 < c) (hG : 0 ≤ G)
    (hgap : 2 ≤ c * G)
    (hcross : t + 2 ∈ Icc (Pt.lon (g (γ.toFun 0))) (Pt.lon (g (γ.toFun 1))))
    (hshift : Pt.lon (g (γ.toFun p)) ≤ t - G) :
    ∃ (r : ℝ) (hr : r ∈ Icc (0 : ℝ) 1), p ≤ r ∧
      Pt.lon (g (γ.toFun r)) = t + 2 ∧ G ≤ γ.cumulativeLength r - γ.cumulativeLength p ∧
      MotionPiece (-1) t g (γ.subcurve r 1 hr.1 hr.2 le_rfl) := by
  let d := Pt.lon ∘ g
  have hd : Continuous d := Pt.continuous_lon.comp g.continuous
  let r := lastDepth d γ (t + 2)
  have hh := depth_visits (γ := γ) hd hcross
  have hr : r ∈ Icc (0 : ℝ) 1 := hh.2.1
  have hpr : p ≤ r := lastDepth_ge_of_reached hd hcross hp
    (show Pt.lon (g (γ.toFun p)) ≤ t + 2 by linarith)
  have he : Pt.lon (g (γ.toFun r)) = t + 2 := hh.2.2.2.1
  have hlen : G ≤ γ.cumulativeLength r - γ.cumulativeLength p := by
    have hu := (abs_le.mp (motion_depth_change (γ := γ) g hp.1 hpr hr.2)).1
    linarith only [hu, he, hshift]
  refine ⟨r, hr, hpr, he, hlen, ?_⟩
  rw [MotionPiece, neg_one_mul]
  constructor
  · intro q hq
    have hu := subParam_mapsTo hr.2 hq
    have hlen' := hlen.trans (sub_le_sub_right (γ.monotone_cumulativeLength hu.1) _)
    have hlong := (hal p _ hp.1 (hpr.trans hu.1) hu.2 (hW.trans hlen')).1
    have hh' := hgap.trans ((mul_le_mul_of_nonneg_left hlen' hc.le).trans hlong)
    rw [ht] at hh'
    exact clearance_right (by rw [add_comm]; exact le_sub_iff_add_le.mp hh')
  intro q hq
  exact clearance_right (depth_ge_after_last (d := d) (γ := γ) hd hcross (subParam_mapsTo hr.2 hq))

end FPP3
