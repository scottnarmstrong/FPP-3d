module

public import FPP3.Moments
public import FPP3.Prism.ContinuumLower
public import FPP3.Braids.ContinuumUpper

/-!
# The fluctuation interval for isotropic continuum first passage percolation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open scoped Distributions

namespace FPP3.Proofs

theorem fluctuation_interval : ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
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
        n ^ ε ≤ Real.sqrt (variance T P) ∧ Real.sqrt (variance T P) ≤ n ^ ((1 : ℝ) / 3 - ε) := by
  intro Ω _ P _ W hW f hpos hrad hf hI σ hσ hb hD hsign
  obtain ⟨a,ha,L,_,hl⟩ :=
    continuum_fluctuation_lower hW f hpos hrad hf hI σ hσ hb hD hsign
  obtain ⟨b,hb',U,_,hu⟩ :=
    continuum_fluctuation_upper hW f hpos hrad hf hI σ hσ hb hD hsign
  exact combine_power_bounds (S := {e : Pt 2 | ‖e‖ = 1}) (L := L) (U := U)
    (A := fun n e => Real.sqrt (variance (fun ω =>
      passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P)) (α := 1/3)
    ha hb' hl hu

end FPP3.Proofs
