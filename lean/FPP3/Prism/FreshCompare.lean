module

public import FPP3.Prism.FreshResidual
import Mathlib.Tactic.Linarith

/-!
# Comparing continuations under two fresh inputs

The earlier and later inputs may differ near the cut. In addition
the comparison density on the continuation may differ from the
original density throughout the newly observed strip.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {d e W c α ε a b u δ v : ℝ} {y : Pt 2}
  {ρ ρL ρR q : Pt 2 → ℝ} {M N : ℕ}

theorem fresh_compare (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (hu : 0 < u) (hu' : u ≤ 1) (hm : Measurable ρ)
    (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ)
    (hM : (b * ‖y‖ + ε) / a ≤ u * M) (hN : b * ((b * ‖y‖ + ε) / a) ≤ u * N)
    (hmL : Measurable ρL) (hbL : ∀ z, 0 ≤ ρL z ∧ ρL z ≤ b)
    (hmR : Measurable ρR) (hbR : ∀ z, 0 ≤ ρR z ∧ ρR z ≤ b)
    (hmq : Measurable q) (hbq : ∀ z, 0 ≤ q z ∧ q z ≤ b) (hδ : 0 ≤ δ) (hv : 0 ≤ v)
    (hl : ∀ x, d - v ≤ Pt.lon x → ρR x ≤ ρL x + δ)
    (hl' : ∀ x, Pt.lon x < d - v → ρR x ≤ ρL x)
    (hr : ∀ x, Pt.lon x ≤ d + v → ρR x ≤ q x + δ)
    (hr' : ∀ x, d + v < Pt.lon x → ρR x ≤ q x) :
    let D := recordCode M N u d ρ γ
    let E := recordCode M N u e ρ γ
    ∃ V : RectifiableCurve (Pt 2), V.toFun 0 = crossingPoint Pt.lon γ d ∧
      V.toFun 1 = crossingPoint Pt.lon γ e ∧
      (∃ h₁ h₂ h₃, V = γ.subcurve (firstDepth Pt.lon γ d) (firstDepth Pt.lon γ e)
        h₁ h₂ h₃) ∧
      (∀ s t, 0 ≤ s → s ≤ t → t ≤ 1 →
        a * (V.cumulativeLength t - V.cumulativeLength s) ≤ b * dist (V.toFun s) (V.toFun t) + ε) ∧
      coneResidual W c u e E ρR ≤ coneResidual W c u d D ρL +
        (pathCost q V - pathCost ρ V) + ε + (4 * b + 2) * u +
        δ * (coneSlope c * (v + 2 * W) + max W (v / c)) := by
  intro D E
  let x := decodedPosition u d D
  let z := decodedPosition u e E
  have hd' : d ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0, h1]; exact hd
  have he' : e ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0, h1]; exact he
  let l := firstDepth Pt.lon γ d
  let r := firstDepth Pt.lon γ e
  have hL : l ∈ Icc (0 : ℝ) 1 := (depth_visits Pt.continuous_lon hd').1
  have hR : r ∈ Icc (0 : ℝ) 1 := (depth_visits Pt.continuous_lon he').1
  have hlr : l ≤ r := firstDepth_mono Pt.continuous_lon hd' he' (by linarith)
  let V := γ.subcurve l r hL.1 hlr hR.2
  have hρ : ∀ z, ρ z ≤ b := fun z => (hb z).2
  have hB := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have he₀ : Pt.lon (γ.toFun l) = d := (depth_visits Pt.continuous_lon hd').2.2.1
  have hW₀ := zero_le_one.trans hW
  have hL₀ : 0 ≤ coneSlope c := (by norm_num : (0 : ℝ) ≤ 5).trans (coneSlope_lower hc)
  refine ⟨V, γ.subcurve_start hL.1 hlr hR.2, γ.subcurve_end hL.1 hlr hR.2,
    ⟨hL.1, hlr, hR.2, rfl⟩, ?_, ?_⟩
  · intro s t hs hst ht
    exact nearCurve_chord hm ha.le hb hε
      (nearCurve_subarc hm hρ hγ hL.1 hlr hR.2) hs hst ht
  obtain ⟨hposL, hzL⟩ := decoded_record h0 h1 hd hu hm ha hb hε hγ hM hN
  obtain ⟨hposR, hzR⟩ := decoded_record h0 h1 he hu hm ha hb hε hγ hM hN
  have hex := (decoded_residual hal hc hW h0 h1 hd hu hu' hm ha hb hε hγ hM hN).1
  have hP : conePrice W (coneSlope c) ρR x ≤ conePrice W (coneSlope c) ρL x +
      δ * (coneSlope c * (v + 2 * W)) :=
    localized_conePrice hmL hbL hmR hbR hex hL₀ hW₀ hv hδ hl hl'
  have hQ : pathCost ρR V ≤ pathCost q V + δ * max W (v / c) :=
    localized_continuation hal hc hW₀ hL.1 hlr hR.2 he₀ hmq hbq hmR hbR hδ hr hr'
  have hres : coneResidual W c u e E ρR ≤ coneResidual W c u d D ρR +
      (pathCost ρR V - pathCost ρ V) + ε + (4 * b + 2) * u :=
    cone_residual_compare hal hc hW hd' he' hgap
      (decodedPosition_lon u d D) (decodedPosition_lon u e E) hu' hposL hposR
      hm hρ hB h0 hε hγ hzL hzR hmR (fun z => (hbR z).2)
  unfold coneResidual at hres ⊢
  unfold x at hP
  linarith only [hP, hQ, hres]

end FPP3
