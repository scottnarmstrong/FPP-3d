module

public import FPP3.Nondegenerate
public import FPP3.Moments
public import Mathlib.Analysis.Calculus.ContDiff.Deriv
import IsotropicVariance.Providers.WhiteNoiseOnProbabilitySpace
import Mathlib.Tactic.Linarith

/-!
# An unconditional baseline in the actual continuum model

The upper bound here comes from the earlier Armstrong–Bou-Rabee theorem,
with exponent strictly below one half. The lower bound is the one-coordinate
argument of `FPP3.Nondegenerate`. Both improvements needed for the conjectured
interval require additional arguments.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open scoped Distributions

namespace FPP3

/-- Uniform in real radii and unit directions. The threshold absorbs the upper constant. -/
theorem baseline_bounds {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (hf : ∀ x, 0 ≤ f x)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1)
    (hi : 0 < ∫ x, f x) (σ : ℝ → ℝ) (hc : Continuous σ)
    (hb : ∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M)
    (hσ : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ c : ℝ, 0 < c ∧ ∃ η : ℝ, 0 < η ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        let T := fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)
        c ≤ Real.sqrt (variance T P) ∧ Real.sqrt (variance T P) ≤ n ^ ((1 : ℝ) / 2 - η) := by
  obtain ⟨m, M, hm, hb⟩ := hb
  have hb' (z) : 0 ≤ σ z ∧ σ z ≤ M := ⟨hm.le.trans (hb z).1, (hb z).2⟩
  obtain ⟨v, hv, hlower⟩ := uniform_variance_lower hW hf hrad hs hi hc hb' hσ
  obtain ⟨μ, _, ε, hε, C, hC, hmoment⟩ :=
    Providers.lintegral_exp_passageTime_le_on_measureSpace
      (m := 2) (by decide) hW f hrad hs σ hc m M hm hb
  obtain ⟨N, hN, hupper⟩ := exists_power_threshold P (α := 1 / 2) (half_pos hε) hC
  refine ⟨Real.sqrt v, Real.sqrt_pos_of_pos hv, ε / 2 / 2, half_pos (half_pos hε), N, hN, ?_⟩
  intro n hn e he T
  have h₁ := hN.trans hn
  have hx : ‖n • e‖ = n := by
    rw [norm_smul, he, mul_one, Real.norm_eq_abs, abs_of_nonneg (zero_le_one.trans h₁)]
  have hxe : 1 ≤ ‖n • e‖ := h₁.trans_eq hx.symm
  refine ⟨Real.sqrt_le_sqrt (hlower _ hxe), ?_⟩
  obtain ⟨hmeas, hexp⟩ := hmoment (n • e) hxe
  refine hupper n hn T hmeas (μ * n) ?_
  rw [hx, show (1 - ε) / 2 = 1 / 2 - ε / 2 by ring] at hexp
  exact hexp

end FPP3
