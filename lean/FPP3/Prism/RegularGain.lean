module

public import FPP3.Prism.CutTransfer
public import FPP3.Prism.ContactError
import Mathlib.Tactic.Linarith

/-!
# Moving a fixed-path saving to the prediction

All coordinates may change simultaneously. Only their individual
changes must be small at the cut. In particular a redraw of a large
strip can be used without a bound on its Euclidean displacement.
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
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {obs : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)} {δ : ℝ}
  {A : Set (Drawing (BoxGrid M))}

theorem regular_gain {g : ℝ} (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hγ : NearCurve (convolutionDensity f σ obs.1) ε γ) (hal : Aligned γ W c α)
    (hη : 0 ≤ η) (hv : ∀ i, |v i| ≤ η) (hv' : ∀ i, Pt.lon (boxPoint s i) ≤ d → v i = 0)
    (hg : 0 ≤ g) (hg' : g ≤ Q / 4)
    (hsave : pathCost (convolutionDensity f σ (noiseShift U obs.1 v)) (prefixPath γ e) -
      pathCost (convolutionDensity f σ obs.1) (prefixPath γ e) ≤ -g)
    (hfrac : cutFraction U (boxPoint s) p f σ Q δ W c u d
      (recordCode N J u d (convolutionDensity f σ obs.1) γ) obs ≤ 1 / 8)
    (herr : cutError b c W ε u (drawError D H (∫ x, f x) p L η) +
      Q * (4 * fiberMass (normalVector (BoxGrid M)) A obs / δ) ≤ g / 4) :
    let ρ := convolutionDensity f σ obs.1
    let D₀ := recordCode N J u d ρ γ
    let D₁ := recordCode N J u e ρ γ
    let C := boxPoint (M := M) s
    cutPrediction U C p d f σ Q δ W c u e D₁ (noiseShift U obs.1 v,obs.2) ≤
      cutPrediction U C p (d+10) f σ Q δ W c u d D₀ obs - g / 2 := by
  intro ρ D₀ D₁ C
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hr : 0 ≤ cutError b c W ε u (drawError D H (∫ x, f x) p L η) := cutError_nonneg hb'.le hc hW hε hu.le
    (drawError_nonneg ((abs_nonneg _).trans (hD 0)) hU.2.1.le (integral_nonneg hpos) p hL hη)
  refine cut_gain hf hσ.continuous ha hb hQ hδ hδ' hA hr hg hg' hfrac herr ?_
  intro x hx
  have hh := sampled_compare (z := (obs,x)) hU hs hf hpos hσ hD ha hb hc hW hp hp' hL
    hu hu' hε hN hJ hd he hgap h0 h1 hγ hal (hz _ hx) hη hv hv'
  exact hh.trans (add_le_add (add_le_add le_rfl hsave) le_rfl)

end FPP3
