module

public import FPP3.Prism.PrefixGain
public import FPP3.Prism.RegularGain
import Mathlib.Tactic.Linarith

/-!
# A saving at the later prediction

The record and the underlying path come from the original realization.
The outer redraw acts on the designated strip. The fresh averages inside
the two predictions still use their own cutoffs.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {a b d e W c α ε D p L Q u η : ℝ} {N J : ℕ} {y : Pt 2}
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {z : Drawing (BoxGrid M)}
  {S : Finset (BoxGrid M)} {δ κ : ℝ} {A : Set (Drawing (BoxGrid M))}

theorem prediction_redraw_gain (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hal : Aligned γ W c α) (hS : ∀ i ∈ S, d < Pt.lon (boxPoint s i))
    (hgood : GoodDraw U L z)
    (hZ : z.1.2 ∈ projectionEvent S (pathGradient f σ U (prefixPath γ e) z.1.1) κ)
    (hY : z.2 ∈ projectionEvent S (pathGradient f σ U (prefixPath γ e) z.1.1) κ)
    (hcost : redrawCostError D H (∫ x, f x) p L (5 * coneSlope c * (e-d)) ≤ √(p * κ) / 2)
    (hγ : NearCurve (convolutionDensity f σ z.1.1) ε γ)
    (hsize : √(p * κ) / 2 ≤ Q / 4)
    (hfrac : cutFraction U (boxPoint s) p f σ Q δ W c u d
      (recordCode N J u d (convolutionDensity f σ z.1.1) γ) z.1 ≤ 1 / 8)
    (herr : cutError b c W ε u (drawError D H (∫ x, f x) p L (3 * √p * L)) +
      Q * (4 * fiberMass (normalVector (BoxGrid M)) A z.1 / δ) ≤ √(p * κ) / 8) :
    let ρ := convolutionDensity f σ z.1.1
    let D₀ := recordCode N J u d ρ γ
    let D₁ := recordCode N J u e ρ γ
    let C := boxPoint (M := M) s
    redrawPrediction U C S p d f σ Q δ W c u e D₁ z ≤
      cutPrediction U C p (d+10) f σ Q δ W c u d D₀ z.1 - √(p * κ) / 4 := by
  intro ρ D₀ D₁ C
  have hh := prefix_redraw_gain hU hs hf hpos hσ (fun t => ha.le.trans (hb t).1) hD hc hW hp hp'
    hL he hgap h0 h1 hal hS hgood hZ hY hcost
  have hv := stripRedraw_bound S hp hp' hgood.1 hgood.2.1 hgood.2.2
  rw [redrawPrediction,stripSample_shift (cellFamily_orthogonal hU) S hp hp']
  refine (regular_gain (obs := z.1) hU hs hf hpos hσ (fun t => (hD t).1) ha hb hc hW
    hp hp' hL hQ hδ hδ' hu hu' hε hN hJ hd he hgap hA hz h0 h1 hγ hal (by positivity)
    hv (fun i hi => stripRedraw_off (fun h => (hS i h).not_ge hi) _ _ _ _)
    (by positivity) hsize hh hfrac (by linarith only [herr])).trans_eq ?_
  ring

end FPP3
