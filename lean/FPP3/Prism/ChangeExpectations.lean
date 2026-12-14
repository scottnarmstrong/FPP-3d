module

public import FPP3.Prism.TestExpectations

/-!
# The cost of the record in the original experiment

The true and redrawn tests use actual cut prices. The comparison
term is identical in both cases and uses independent innovations at
fixed original observations and records.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {v D r : ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))} {ψ : ℝ → ℝ}

noncomputable def actualChangeMean (μ : Measure (WhiteNoiseConfig (Pt 2))) (ψ : ℝ → ℝ)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p B E v : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J) : ℝ :=
  ∫ z, ψ (actualChange U C p B E v f σ Q δ W c u t (R z.1) z) ∂μ.prod (normalVector ι)

noncomputable def redrawnChangeMean (S : Finset ι) (μ : Measure (WhiteNoiseConfig (Pt 2))) (ψ : ℝ → ℝ)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p B E v : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J) : ℝ :=
  ∫ z, (∫ y, ψ (redrawnChange S U C p B E v f σ Q δ W c u t (R z.1) (z,y)) ∂normalVector ι)
    ∂μ.prod (normalVector ι)

noncomputable def freshChangeMean (μ : Measure (WhiteNoiseConfig (Pt 2))) (ψ : ℝ → ℝ)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E v : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J) : ℝ :=
  ∫ z, (∫ y, ψ (freshChange U C p A B E v f σ Q δ W c u t (R z.1) z y) ∂normalVector ι)
    ∂μ.prod (normalVector ι)

theorem actual_change_discrepancy (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (hA : A ≤ t+10)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (h : E ≤ B) (h' : B ≤ A) (hv : 0 < v)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0)
    {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i})
    (W c u : ℝ) :
    (∫ z, exposureTest U C A p (referenceTest univ ψ U C p A B E v f σ Q δ W c u t (R z.1))
      z ∂μ.prod (normalVector ι)) =
      actualChangeMean μ ψ U C p B E v f σ Q δ W c u t R -
      freshChangeMean μ ψ U C p A B E v f σ Q δ W c u t R := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hi := integrable_referenceTest (μ := μ) (N := N) (J := J) hf hσ ha hb hu hA hψ hψ₀
    univ p B E hv hQ hδ hδ' W c u
  rw [selected_test_integral hμ hU hd C A hp hp' hi]
  simp_rw [referenceTest_actual hU hp hp' h h',
    referenceTest_fresh hf hσ ha hb hU hp hp' hψ hψ₀ univ C A B E hv hQ hδ hδ']
  rfl

theorem redrawn_change_discrepancy (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (hA : A ≤ t+10)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (h : E ≤ B) (h' : B ≤ A) (hv : 0 < v)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hψ : LipschitzWith 1 ψ) (hψ₀ : ψ 0 = 0)
    {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i})
    (W c u : ℝ) {S : Finset ι}
    (hs : ∀ i ∈ S, E < Pt.lon (C i) ∧ Pt.lon (C i) ≤ B) :
    (∫ z, exposureTest U C A p (referenceTest (S : Set ι)ᶜ ψ U C p A B E v f σ Q δ W c u t
      (R z.1)) z ∂μ.prod (normalVector ι)) =
      redrawnChangeMean S μ ψ U C p B E v f σ Q δ W c u t R -
      freshChangeMean μ ψ U C p A B E v f σ Q δ W c u t R := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hi := integrable_referenceTest (μ := μ) (N := N) (J := J) hf hσ ha hb hu hA hψ hψ₀
    (S : Set ι)ᶜ p B E hv hQ hδ hδ' W c u
  rw [selected_test_integral hμ hU hd C A hp hp' hi]
  simp_rw [referenceTest_redraw hU hp hp' h h' hs,
    referenceTest_fresh hf hσ ha hb hU hp hp' hψ hψ₀ (S : Set ι)ᶜ C A B E hv hQ hδ hδ']
  rfl

end FPP3
