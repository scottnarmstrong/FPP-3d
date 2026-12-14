module

public import FPP3.Prism.ConePrice
public import FPP3.Prism.FirstVisit
import Mathlib.Tactic.Linarith

/-!
# The arc arriving at a first visit satisfies the cone restriction

A buffer of two units covers the final rounding segment. Four units
cover the two connectors when extending an earlier path.
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Infra.Curves

namespace FPP3

noncomputable def coneSlope (c : ℝ) : ℝ := 5 + 1 / c

theorem coneSlope_lower {c : ℝ} (hc : 0 < c) : 5 ≤ coneSlope c :=
  le_add_of_nonneg_right (by positivity)

theorem aligned_length_budget {d W c r : ℝ} (hc : 0 < c) (hW : 1 ≤ W) (hd : 0 ≤ d)
    (h : W ≤ r → c * r ≤ d) :
    r + 2 ≤ coneSlope c * (d + 2 * W) := by
  have hp := coneSlope_lower hc
  have hu : 5 * d ≤ coneSlope c * d := mul_le_mul_of_nonneg_right hp hd
  have hv : 5 * W ≤ coneSlope c * W := mul_le_mul_of_nonneg_right hp (zero_le_one.trans hW)
  rcases le_total r W with hr|hr
  · linarith only [hr, hu, hv, hW, hd]
  have hr' : r ≤ d / c := (le_div_iff₀' hc).mpr (h hr)
  have he : coneSlope c * d = 5 * d + d / c := by rw [coneSlope, add_mul, one_div, inv_mul_eq_div]
  linarith only [hr', he, hv, hW, hd]

theorem continuation_length_budget {d W c r : ℝ} (hc : 0 < c) (hW : 1 ≤ W)
    (hd : W ≤ d) (h : W ≤ r → c * r ≤ d) :
    r + 4 ≤ coneSlope c * d := by
  rcases le_total r W with hr|hr
  · linarith only [hr, hW, hd, mul_le_mul_of_nonneg_right (coneSlope_lower hc)
      (zero_le_one.trans (hW.trans hd))]
  have hr' : r ≤ d / c := (le_div_iff₀' hc).mpr (h hr)
  rw [coneSlope, add_mul, one_div, inv_mul_eq_div]
  linarith only [hr', hW, hd]

variable {γ : RectifiableCurve (Pt 2)} {d W c α l R : ℝ}

theorem first_visit_arc (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (hd : d ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)))
    (hl : 0 ≤ l) (hlp : l ≤ firstDepth Pt.lon γ d) (hR : R ≤ 2) :
    ConeArc d W (coneSlope c)
      (γ.subcurve l (firstDepth Pt.lon γ d) hl hlp (depth_visits Pt.continuous_lon hd).1.2) R := by
  intro t ht
  let p := firstDepth Pt.lon γ d
  let q := subParam l p t
  have hp : p ∈ Icc (0 : ℝ) 1 := (depth_visits Pt.continuous_lon hd).1
  have he : Pt.lon (γ.toFun p) = d := (depth_visits Pt.continuous_lon hd).2.2.1
  have hq : q ∈ Icc (0 : ℝ) p := Icc_subset_Icc hl le_rfl (subParam_mapsTo hlp ht)
  have hu := depth_le_before_first (γ := γ) Pt.continuous_lon hd hq
  rw [remaining_subarc _ _ _ _ ht]
  refine ⟨hu.trans (le_add_of_nonneg_right (by norm_num)), ?_⟩
  refine (add_le_add le_rfl hR).trans (aligned_length_budget hc hW (sub_nonneg.mpr hu) ?_)
  intro hlen
  have hlong := (hal q p hq.1 hq.2 hp.2 hlen).1
  rw [he] at hlong
  exact hlong

theorem rounded_visit_chord {x y : Pt 2} (hx : Pt.lon x = d) (hy : Pt.lon y = d)
    (hc : 0 < c) (hW : 1 ≤ W) (hd : dist x y ≤ 2) :
    ConeArc d W (coneSlope c) (chord x y) 0 := by
  have hh : 2 ≤ coneSlope c * (d - d + 2 * W) := by
    linarith only [hW, mul_le_mul_of_nonneg_right (coneSlope_lower hc) (zero_le_one.trans hW)]
  refine coneArc_chord ?_ ?_
  · rw [coneAllowance, hx, add_zero]
    exact ⟨by linarith, hd.trans hh⟩
  rw [coneAllowance, hy]
  exact ⟨by linarith, two_pos.le.trans hh⟩

end FPP3
