module

public import FPP3.Prism.TripSequence
public import IsotropicVariance.Paper.Proofs.Bridge.White

/-!
# Consequence of failure of the uniform positive exponent

The statement starts on an arbitrary white-noise probability space and
ends with measurable records on its canonical configuration law.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Filter Metric
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs
open scoped Distributions Topology

namespace FPP3

theorem continuum_subpower_records {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} (hp : ∀ z, 0 ≤ f z)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hI : 0 < ∫ z, f z) {σ : ℝ → ℝ} (hσ : ContDiff ℝ 2 σ)
    (hb : ∃ a b : ℝ, 0 < a ∧ ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 → n ^ ε ≤
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P)) :
    let μ := P.map W
    let A := axisFluctuation μ id f σ
    ∃ (n : ℕ → ℝ) (Γ : ℕ → ℕ → RectifiableCurve (Pt 2))
      (s : ℕ → WhiteNoiseConfig (Pt 2) → ℕ),
      (∀ k, exp 2 ≤ n k) ∧ Tendsto n atTop atTop ∧
      Tendsto (fun k => log (recordBudget A (n k)) / (scaleCount (n k) : ℝ)) atTop (𝓝 0) ∧
      (∀ k, Measurable (s k)) ∧ (∀ k j, (Γ k j).toFun 0 = 0 ∧ (Γ k j).toFun 1 = n k • e₁) ∧
      (∀ k ν, NearCurve (convolutionDensity f σ ν) (1 / n k) (Γ k (s k ν))) ∧
      Tendsto (fun k => informationPerScale μ f σ (n k) (Γ k) (s k)) atTop (𝓝 0) := by
  intro μ A
  have hμ : IsWhiteNoise id μ := Bridge.isWhiteNoise_id_map hW
  obtain ⟨n, h₀, hn, hsmall⟩ :=
    continuum_subpower_sequence hW hrad hs hσ.continuous hb hfail
  have he : axisFluctuation P W f σ = A := by
    funext r
    exact congrArg Real.sqrt
      (passage_identDistrib hW hμ hs hσ.continuous 0 (r • e₁)).variance_eq
  rw [he] at hsmall
  obtain ⟨a, b, ha, hab⟩ := hb
  obtain ⟨Γ, s, hm, hxy, hnear, hlim⟩ :=
    subpower_information hμ hp hrad hs hI hσ ha hab hd h₀ hn hsmall
  exact ⟨n, Γ, s, h₀, hn, hsmall, hm, hxy, hnear, hlim⟩

end FPP3
