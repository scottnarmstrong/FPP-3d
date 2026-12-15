module

public import FPP3.Braids.NoCriticalLaw
public import FPP3.Braids.OriginMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An upper fluctuation exponent strictly below one third
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open scoped Distributions

namespace FPP3


theorem continuum_fluctuation_upper : ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)}, IsWhiteNoise W P →
    ∀ f : 𝓓((⊤ : Opens (Pt 2)), ℝ), (∀ x, 0 ≤ f x) →
    (∀ x y, ‖x‖ = ‖y‖ → f x = f y) →
    tsupport ⇑f ⊆ Metric.closedBall 0 1 → 0 < (∫ x, f x) →
    ∀ σ : ℝ → ℝ, ContDiff ℝ 2 σ →
    (∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M) →
    (∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B) →
    ((∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) →
    ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        let T := fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)
        Real.sqrt (variance T P) ≤ n ^ ((1 : ℝ) / 3 - ε) := by
  intro Ω _ P _ W hW f hpos hrad hf _ σ hσ hb _ hsign
  obtain ⟨m,M,hm,hM⟩ := hb
  by_contra hfail
  obtain ⟨ν,hν,_⟩ := continuum_moment_limit hW hrad hf hσ.continuous hm hM hpos hsign hfail
  exact hν.impossible

end FPP3
