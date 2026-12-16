module

public import FPP3.Slow.ContinuumSlow
public import FPP3.Slots.Exclusion

/-!
# An explicit lower power for isotropic continuum first passage percolation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open scoped Distributions

namespace FPP3.Proofs

theorem fluctuation_lower_one_twenty_second : ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)}, IsWhiteNoise W P →
    ∀ f : 𝓓((⊤ : Opens (Pt 2)), ℝ), (∀ x, 0 ≤ f x) →
    (∀ x y, ‖x‖ = ‖y‖ → f x = f y) →
    tsupport ⇑f ⊆ Metric.closedBall 0 1 → 0 < (∫ x, f x) →
    ∀ σ : ℝ → ℝ, ContDiff ℝ 2 σ →
    (∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M) →
    (∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B) →
    ((∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) →
    ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        let T := fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)
        n ^ ((1 : ℝ) / 22) ≤ Real.sqrt (variance T P) := by
  intro Ω _ P _ W hW f hpos hrad hf hI σ hσ hb hD hsign
  by_contra hfail
  obtain ⟨ρ, ν, hρ, hr, hν⟩ :=
    continuum_slow_law hW hpos hrad hf hI hσ hb hD hsign hfail
  exact hν.impossible hρ hr

end FPP3.Proofs
