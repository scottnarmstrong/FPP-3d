module

public import FPP3.Prism.PrefixPath
public import FPP3.Prism.FreshCompare
import Mathlib.Tactic.Linarith

/-!
# Charging a displacement to the entire later prefix

Subtract the cost variation on the earlier prefix. The cone there
bounds the discrepancy by its local length at the cut. This avoids
differentiating a reparametrization of the continuation.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {d e W c α ε a b u δ : ℝ} {y : Pt 2}
  {ρ ρL ρR q : Pt 2 → ℝ} {M N : ℕ}

theorem prefixPath_split (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b)
    (γ : RectifiableCurve (Pt 2)) (hd : 0 ≤ firstDepth Pt.lon γ d)
    (hde : firstDepth Pt.lon γ d ≤ firstDepth Pt.lon γ e) (he : firstDepth Pt.lon γ e ≤ 1) :
    pathCost ρ (prefixPath γ d) + pathCost ρ
      (γ.subcurve (firstDepth Pt.lon γ d) (firstDepth Pt.lon γ e) hd hde he) =
      pathCost ρ (prefixPath γ e) := by
  unfold pathCost prefixPath
  rw [← ENNReal.toReal_add (pathCost_finite hb _) (pathCost_finite hb _),
    γ.cost_subcurve_add hm.ennreal_ofReal le_rfl hd hde he]

theorem prefixPath_local_cost (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (hd : d ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)))
    (hm : Measurable ρ) (hb : ∀ z, 0 ≤ ρ z ∧ ρ z ≤ b)
    (hmq : Measurable q) (hbq : ∀ z, 0 ≤ q z ∧ q z ≤ b) (hδ : 0 ≤ δ)
    (hq : ∀ x, ρ x ≤ q x + δ) (hq' : ∀ x, Pt.lon x < d - 2 → ρ x ≤ q x) :
    pathCost ρ (prefixPath γ d) ≤ pathCost q (prefixPath γ d) +
      δ * (coneSlope c * (2 + 2 * W)) := by
  have hS : MeasurableSet {x : Pt 2 | d - 2 ≤ Pt.lon x} :=
    (isClosed_le continuous_const Pt.continuous_lon).measurableSet
  have hh := localized_pathCost (prefixPath γ d) hmq hbq hm hb hS
    (fun _ _ _ => hq _) (fun _ _ hx => hq' _ (lt_of_not_ge hx))
  have hL : 0 ≤ coneSlope c := (by norm_num : (0 : ℝ) ≤ 5).trans (coneSlope_lower hc)
  exact hh.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (cone_occupied_slab (prefixPath_cone hal hc hW hd) hL (zero_le_one.trans hW)
      (by norm_num)) hδ))

theorem fresh_prefix_compare (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (hu : 0 < u) (hu' : u ≤ 1) (hm : Measurable ρ)
    (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ)
    (hM : (b * ‖y‖ + ε) / a ≤ u * M) (hN : b * ((b * ‖y‖ + ε) / a) ≤ u * N)
    (hmL : Measurable ρL) (hbL : ∀ z, 0 ≤ ρL z ∧ ρL z ≤ b)
    (hmR : Measurable ρR) (hbR : ∀ z, 0 ≤ ρR z ∧ ρR z ≤ b)
    (hmq : Measurable q) (hbq : ∀ z, 0 ≤ q z ∧ q z ≤ b) (hδ : 0 ≤ δ)
    (h : ∀ x, ρR x ≤ ρL x + δ ∧ ρR x ≤ q x + δ ∧ ρ x ≤ q x + δ)
    (hl : ∀ x, Pt.lon x < d - 2 → ρR x ≤ ρL x)
    (hr : ∀ x, d + 2 < Pt.lon x → ρR x ≤ q x)
    (hq : ∀ x, Pt.lon x < d - 2 → ρ x ≤ q x) :
    coneResidual W c u e (recordCode M N u e ρ γ) ρR ≤
      coneResidual W c u d (recordCode M N u d ρ γ) ρL +
        (pathCost q (prefixPath γ e) - pathCost ρ (prefixPath γ e)) +
        ε + (4 * b + 2) * u + δ * (2 * (coneSlope c * (2 + 2 * W)) + max W (2 / c)) := by
  obtain ⟨V,_,_,⟨h₁,h₂,h₃,rfl⟩,_,hh⟩ := fresh_compare hal hc hW h0 h1 hd he hgap hu hu' hm
    ha hb hε hγ hM hN hmL hbL hmR hbR hmq hbq hδ (show (0 : ℝ) ≤ 2 by norm_num)
    (fun x _ => (h x).1) hl (fun x _ => (h x).2.1) hr
  have hd' : d ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0,h1]; exact hd
  have hl' := prefixPath_local_cost hal hc hW hd' hm (fun z => ⟨ha.le.trans (hb z).1,(hb z).2⟩)
    hmq hbq hδ (fun x => (h x).2.2) hq
  have h₄ := prefixPath_split hm (fun z => (hb z).2) γ h₁ h₂ h₃
  have h₅ := prefixPath_split hmq (fun z => (hbq z).2) γ h₁ h₂ h₃
  linarith only [hh,hl',h₄,h₅]

end FPP3
