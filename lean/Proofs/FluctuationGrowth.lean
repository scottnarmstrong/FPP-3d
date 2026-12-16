module

public import FPP3.Growth.CommonAxis

/-!
# Comparing fluctuations at arbitrary lengths and in arbitrary directions

The canonical model on the space of noise configurations supplies the
common constants. The law of the noise transfers the estimate to the
given probability space, and isotropy applies at each length separately.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open scoped Distributions

namespace FPP3.Proofs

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
          B / A ≤ c⁻¹ * (n / m) ^ ((1 : ℝ) / 3 - ε) := by
  obtain ⟨ε,c,_,_,hε,hc,_,_,h⟩ := common_axis_growth
  refine ⟨ε,c,hε,hc,?_⟩
  intro Ω _ P _ W hW f hpos hrad hf hI σ hσ hb hD hsign
  have hμ : IsWhiteNoise id (P.map W) :=
    IsotropicVariance.Paper.Proofs.Bridge.isWhiteNoise_id_map hW
  obtain ⟨M,hM,_,hu⟩ := h hμ hpos hrad hf hI hσ hb hD hsign
  obtain ⟨a,b,ha,hb⟩ := hb
  refine ⟨M,hM,?_⟩
  intro m hm n hn e he g hg
  have hm' := (zero_le_one.trans hM).trans hm
  dsimp only
  rw [canonical_axisFluctuation hW hrad hf hσ.continuous ha hb hm' he,
    canonical_axisFluctuation hW hrad hf hσ.continuous ha hb (hm'.trans hn) hg]
  exact hu m hm n hn

end FPP3.Proofs
