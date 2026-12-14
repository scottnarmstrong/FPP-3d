module

public import FPP3.Isotropy
public import FPP3.Prism.Parameters

/-!
# The contradiction sequence for continuum passage times

Negating the uniform assertion in Prism allows the direction to depend on
the radius. Rotational invariance removes this dependence before choosing
the sequence.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Filter Real
open scoped Distributions Topology

namespace FPP3

theorem continuum_subpower_sequence {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1) {σ : ℝ → ℝ} (hc : Continuous σ)
    (hb : ∃ a b : ℝ, 0 < a ∧ ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 → n ^ ε ≤
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P)) :
    let A := axisFluctuation P W f σ
    ∃ n : ℕ → ℝ, (∀ k, exp 2 ≤ n k) ∧ Tendsto n atTop atTop ∧
      Tendsto (fun k => log (recordBudget A (n k)) / (scaleCount (n k) : ℝ)) atTop (𝓝 0) := by
  intro A
  refine subpower_sequence (A := A) axisFluctuation_nonneg ?_
  rintro ⟨ε, hε, N, hN, hlower⟩
  apply hfail
  refine ⟨ε, hε, N, hN, ?_⟩
  intro n hn e he
  rw [sqrt_variance_eq_axisFluctuation (by decide : 1 ≤ 2) hW hrad hs hc hb
    ((zero_le_one.trans hN).trans hn) he]
  exact hlower n hn

end FPP3
