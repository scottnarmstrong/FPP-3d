module

public import FPP3.Prism.ContactError
public import FPP3.Prism.LargeWindow

/-!
# Common events for the one-sided comparisons

The alignment event on the original medium is valid at once for all
crossings. The event on the three Gaussian vectors is valid for every
cutoff and every choice of displacement. The expectation bound is
therefore unchanged on translating a plane index.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem trip_contact_events (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) :
    ∃ B₀ : ℝ, 100 ≤ B₀ ∧ ∀ {n B ε W L : ℝ} {ι : Type} [Fintype ι]
      {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}, B₀ ≤ B → 1 + log (2 + n) ≤ B →
      B ^ 800 ≤ n → 0 ≤ ε → ε ≤ 1 / n → B ^ 5 ≤ W → 0 ≤ L → OrthoTests U →
      ∃ (G : Set (WhiteNoiseConfig (Pt 2))) (A : Set (Drawing ι)),
        MeasurableSet G ∧ MeasurableSet A ∧ μ.real Gᶜ ≤ 2 * exp (-(B ^ 2)) ∧
        (drawLaw μ ι).real A ≤ 6 * (Fintype.card ι : ℝ) * exp (-(L ^ 2) / 2) ∧
        (∀ ν ∈ G, ∀ γ : RectifiableCurve (Pt 2), γ.toFun 0 = 0 → γ.toFun 1 = n • e₁ →
          NearCurve (convolutionDensity f σ ν) ε γ →
          Aligned γ W (a / (4 * b)) (a / (8 * b))) ∧
        (∀ z ∉ A, GoodDraw U L z) ∧
        ∀ {Q δ : ℝ}, 0 < Q → 0 < δ → δ ≤ 1 → ∀ r : ℝ,
          (∫ obs, contactError r Q δ G A obs ∂μ.prod (normalVector ι)) ≤
            r + Q * (4 * (6 * (Fintype.card ι : ℝ) * exp (-(L ^ 2) / 2)) / δ) +
            2 * exp (-(B ^ 2)) * priceRange Q δ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨B₀,hB₀,h⟩ := aligned_trip_event hμ hrad hf hσ ha hb
  refine ⟨B₀,hB₀,?_⟩
  intro n B ε W L ι _ U hB hlog hn hε he hW hL hU
  obtain ⟨G,hG,hg,hγ⟩ := h hB hlog hn hε he hW
  obtain ⟨A,hA,hp,hz⟩ := good_draw_event hμ hU hL
  refine ⟨G,A,hG,hA,hg,hp,hγ,hz,?_⟩
  intro Q δ hQ hδ hδ' r
  rw [contactError_integral μ r Q δ hG hA]
  exact add_le_add (add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hp (by norm_num)) hδ.le) hQ.le))
    (mul_le_mul_of_nonneg_right hg (priceRange_nonneg hQ hδ hδ'))

end FPP3
