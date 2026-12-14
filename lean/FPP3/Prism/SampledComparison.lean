module

public import FPP3.Prism.SampledGap
public import FPP3.Prism.PrefixContinuation

/-!
# Comparison for coupled draws

The result holds on one Gaussian event independent of the chosen
displacement. The earlier label, the later label, and the original
curve are held fixed in both restricted costs.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {a b d e W c α ε D p L Q u η : ℝ} {N J : ℕ} {y : Pt 2}
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {z : Drawing (BoxGrid M)}

noncomputable def cutError (b c W ε u δ : ℝ) : ℝ :=
  ε + (4 * b + 2) * u + δ * (2 * (coneSlope c * (2 + 2 * W)) + max W (2 / c))

theorem sampled_compare (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ) (hD : ∀ t, |deriv σ t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hγ : NearCurve (convolutionDensity f σ z.1.1) ε γ) (hal : Aligned γ W c α)
    (hz : GoodDraw U L z) (hη : 0 ≤ η) (hv : ∀ i, |v i| ≤ η)
    (hv' : ∀ i, Pt.lon (boxPoint s i) ≤ d → v i = 0) :
    let ρ := convolutionDensity f σ z.1.1
    let q := convolutionDensity f σ (noiseShift U z.1.1 v)
    let δ := drawError D H (∫ x, f x) p L η
    let D₀ := recordCode N J u d ρ γ
    let D₁ := recordCode N J u e ρ γ
    coneResidual W c u e D₁ (convolutionDensity f σ
      (sampledNoise U (boxPoint s) p d ((noiseShift U z.1.1 v,z.1.2),z.2))) ≤
        coneResidual W c u d D₀ (convolutionDensity f σ
          (sampledNoise U (boxPoint s) p (d+10) z)) +
        (pathCost q (prefixPath γ e) - pathCost ρ (prefixPath γ e)) +
        cutError b c W ε u δ := by
  intro ρ q δ D₀ D₁
  have hm (ν) : Measurable (convolutionDensity f σ ν) :=
    (hσ.continuous.comp (continuous_noiseField hf ν)).measurable
  have hh (ν x) : 0 ≤ convolutionDensity f σ ν x ∧ convolutionDensity f σ ν x ≤ b :=
    ⟨ha.le.trans (hb _).1, (hb _).2⟩
  have hδ : 0 ≤ δ := drawError_nonneg ((abs_nonneg _).trans (hD 0)) hU.2.1.le
    (integral_nonneg hpos) p hL hη
  rw [sampledNoise_commute (cellFamily_orthogonal hU) hp hp' hv' z]
  unfold cutError
  rw [← add_assoc, ← add_assoc]
  exact fresh_prefix_compare hal hc hW h0 h1 hd he hgap hu hu' (hm _)
    ha (fun _ => hb _) hε hγ hN hJ (hm _) (hh _) (hm _) (hh _) (hm _) (hh _) hδ
    (sampled_gap hU hpos hσ hD hp hp' hL d hz hη hv)
    (fun _ hx => (sampled_before_cut hU hs hf σ hp hp' z hv' hx).le)
    (fun _ hx => (sampled_after_cut hU hs hf σ hp hp' z v hx).le)
    (fun _ hx => (displaced_before_cut hU hs hf σ z.1.1 hv' hx).ge)

end FPP3
