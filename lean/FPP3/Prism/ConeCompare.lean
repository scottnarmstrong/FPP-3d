module

public import FPP3.Prism.ConeArrival
public import FPP3.Prism.ConeContinue
import Mathlib.Tactic.Linarith

/-!
# Comparing restricted arrival residuals in another medium

The arbitrary comparison density is evaluated on the fixed actual
continuation. All dependence on the two endpoint prices is through
their rounding errors.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {d e W c α ε b u z w : ℝ} {x y : Pt 2}
  {ρ ρ' : Pt 2 → ℝ}

theorem arc_cost_arrival (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hε : 0 ≤ ε)
    (h0 : γ.toFun 0 = 0) (hγ : NearCurve ρ ε γ)
    {l r : ℝ} (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ 1) :
    passageTime ρ 0 (γ.toFun l) + pathCost ρ (γ.subcurve l r hl hlr hr) ≤
      passageTime ρ 0 (γ.toFun r) + ε := by
  have hh := subarc_cost_bound hm hb hε hγ le_rfl (hl.trans hlr) hr
  rw [h0] at hh
  have hp := passage_le_pathCost hb (γ.subcurve 0 l le_rfl hl (hlr.trans hr))
    ((γ.subcurve_start le_rfl hl (hlr.trans hr)).trans h0) (γ.subcurve_end le_rfl hl (hlr.trans hr))
  refine (add_le_add hp le_rfl).trans (le_trans ?_ hh)
  unfold pathCost
  rw [← ENNReal.toReal_add (pathCost_finite hb _) (pathCost_finite hb _),
    γ.cost_subcurve_add hm.ennreal_ofReal le_rfl hl hlr hr]

theorem cone_residual_compare (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (hd : d ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)))
    (he : e ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1))) (hgap : W ≤ e - d)
    (hx : Pt.lon x = d) (hy : Pt.lon y = e) (hu : u ≤ 1)
    (hleft : dist (crossingPoint Pt.lon γ d) x ≤ 2 * u)
    (hright : dist (crossingPoint Pt.lon γ e) y ≤ 2 * u)
    (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hb' : 0 ≤ b)
    (h0 : γ.toFun 0 = 0) (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ)
    (hz : |arrival ρ γ d - z| ≤ u) (hw : |arrival ρ γ e - w| ≤ u)
    (hm' : Measurable ρ') (hρ' : ∀ z, ρ' z ≤ b) :
    let δ := γ.subcurve (firstDepth Pt.lon γ d) (firstDepth Pt.lon γ e)
      (depth_visits Pt.continuous_lon hd).1.1
      (firstDepth_mono Pt.continuous_lon hd he (by linarith))
      (depth_visits Pt.continuous_lon he).1.2
    conePrice W (coneSlope c) ρ' y - w ≤ conePrice W (coneSlope c) ρ' x - z +
      (pathCost ρ' δ - pathCost ρ δ) + ε + (4 * b + 2) * u := by
  intro δ
  obtain ⟨V, hV0, hV1, hl, hV, hcost⟩ :=
    visit_continuation (b := b) hal hc hW hd he hgap hx hy hu hleft hright
  have hex := (cone_arrival_estimate hal hc hW h0 hd hx hu hleft hm hb hb' hε hγ hz).1
  have hd' : Pt.lon x ≤ Pt.lon y := by rw [hx, hy]; linarith
  have hl' : V.length.toReal ≤ coneSlope c * (Pt.lon y - Pt.lon x) := by rwa [hx, hy]
  have hV' : ConeArc (Pt.lon y) W (coneSlope c) V 0 := by rwa [hy]
  have h₁ := (conePrice_extend hm' hρ' hex hV0 hV1 hd' hl' hV').trans
    (add_le_add le_rfl (hcost ρ' hm' hρ' hb'))
  have h₂ : arrival ρ γ d + pathCost ρ δ ≤ arrival ρ γ e + ε :=
    arc_cost_arrival hm hb hε h0 hγ (depth_visits Pt.continuous_lon hd).1.1
      (firstDepth_mono Pt.continuous_lon hd he (by linarith))
      (depth_visits Pt.continuous_lon he).1.2
  change conePrice W (coneSlope c) ρ' y ≤ conePrice W (coneSlope c) ρ' x +
    (pathCost ρ' δ + 4 * b * u) at h₁
  linarith only [h₁, h₂, (abs_le.mp hz).1, (abs_le.mp hw).2]

end FPP3
