module

public import FPP3.Prism.RedrawCost
public import FPP3.Prism.StripSampling
import Mathlib.Tactic.Linarith

/-!
# A saving on the actual prefix

Alignment bounds the length that can feel the strip redraw. The
original path can depend on the entire original Gaussian input.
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

theorem prefix_redraw_gain (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hσ' : ∀ t, 0 ≤ σ t) (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W) (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hal : Aligned γ W c α) (hS : ∀ i ∈ S, d < Pt.lon (boxPoint s i))
    (hgood : GoodDraw U L z)
    (hZ : z.1.2 ∈ projectionEvent S (pathGradient f σ U (prefixPath γ e) z.1.1) κ)
    (hY : z.2 ∈ projectionEvent S (pathGradient f σ U (prefixPath γ e) z.1.1) κ)
    (hcost : redrawCostError D H (∫ x, f x) p L (5 * coneSlope c * (e-d)) ≤ √(p * κ) / 2) :
    let v := stripRedraw S p (noiseVector U z.1.1) z.1.2 z.2
    pathCost (convolutionDensity f σ (noiseShift U z.1.1 v)) (prefixPath γ e) -
      pathCost (convolutionDensity f σ z.1.1) (prefixPath γ e) ≤ -(√(p * κ) / 2) := by
  intro v
  have ht : e ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0,h1]; exact he
  have hl : 0 < coneSlope c := by linarith only [coneSlope_lower hc]
  have hlen := cone_recent_length (prefixPath_cone hal hc hW ht) hW hl hgap
  refine (strip_path_saving hU hs hf hpos hσ hσ' hD hp hp' hL hgood.1 hgood.2.1 hgood.2.2
    (measurableSet_le measurable_const Pt.continuous_lon.measurable) hlen
    (fun i hi => recent_cell_subset (by linarith only [hS i hi])) hZ hY).trans ?_
  linarith only [hcost]

end FPP3
