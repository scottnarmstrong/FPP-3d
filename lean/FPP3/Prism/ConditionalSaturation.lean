module

public import FPP3.Prism.RedrawKernel

/-!
# Saturation probability with the original label retained

The expectation is over the original configuration and the auxiliary
standard vector. The inner probability uses only the fresh vector.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {a b t W c α ε D p L Q u : ℝ} {N J : ℕ} {y : Pt 2}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
  {G : Set (WhiteNoiseConfig (Pt 2))}

theorem conditional_saturation (hμ : IsWhiteNoise id μ)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ) (hd : ∀ z, |deriv σ z| ≤ D)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hQ : 0 < Q)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (ht : t ∈ Icc 0 (Pt.lon y)) (hG : MeasurableSet G) (hsel : Measurable sel)
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (herr : ε + (2 * b + 1) * u + D * (3 * √p * L * (H * ∫ x, f x)) * max W (12 / c)
      ≤ Q / 20) :
    let d := fun ν => recordCode N J u t (convolutionDensity f σ ν) (Γ (sel ν))
    let S := saturationEvent U (boxPoint s) p f σ W c u t Q d
    (∫ z, fiberMass (normalVector (BoxGrid M)) S z ∂μ.prod (normalVector (BoxGrid M))) ≤
        μ.real Gᶜ + 6 * (Fintype.card (BoxGrid M) : ℝ) * exp (-(L ^ 2) / 2) +
          2 * (variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ /
            (Q / 10) ^ 2) := by
  intro d S
  have hm : MeasurableSet S := measurable_saturationEvent hf hσ.continuous ha hb U
    (boxPoint s) p W c u t Q (recordCode_measurable hf hσ.continuous ha hb hsel Γ N J u t)
  rw [fiberMass_integral _ hm]
  exact sampled_saturation (Γ := fun ν => Γ (sel ν)) hμ hU hs hf hpos hσ hd ha hb hc hW
    hp hp' hL hu hu' hε hQ hN hJ ht hG hg herr

end FPP3
