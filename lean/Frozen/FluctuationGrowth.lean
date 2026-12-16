module

public import IsotropicVariance.Statements.Curves.PassageTime
public import IsotropicVariance.Statements.Density.ConvolutionDensity
public import IsotropicVariance.Statements.Noise.IsWhiteNoise
public import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Proofs.FluctuationGrowth

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open scoped Distributions

namespace FPP3

theorem fluctuation_growth : ∃ ε c : ℝ, 0 < ε ∧ 0 < c ∧
    ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)}, IsWhiteNoise W P →
    ∀ f : 𝓓((⊤ : Opens (Pt 2)), ℝ), (∀ x, 0 ≤ f x) →
    (∀ x y, ‖x‖ = ‖y‖ → f x = f y) →
    tsupport ⇑f ⊆ Metric.closedBall 0 1 → 0 < (∫ x, f x) →
    ∀ σ : ℝ → ℝ, ContDiff ℝ 2 σ →
    (∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M) →
    (∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B) →
    ((∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) →
    ∃ M : ℝ, 1 ≤ M ∧
      ∀ m : ℝ, M ≤ m → ∀ n : ℝ, m ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 → ∀ g : Pt 2, ‖g‖ = 1 →
        let A := Real.sqrt (variance (fun ω =>
          passageTime (convolutionDensity f σ (W ω)) 0 (m • e)) P)
        let B := Real.sqrt (variance (fun ω =>
          passageTime (convolutionDensity f σ (W ω)) 0 (n • g)) P)
        0 < A ∧ c * (n / m) ^ ((50 : ℝ) / 1099 + ε) ≤ B / A ∧
          B / A ≤ c⁻¹ * (n / m) ^ ((1 : ℝ) / 3 - ε) := by exact FPP3.Proofs.fluctuation_growth

end FPP3
