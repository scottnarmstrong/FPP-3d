module

public import FPP3.Prism.TripChange
public import FPP3.Prism.HorizontalExpectation
public import FPP3.Prism.HorizontalSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Prices indexed by the plane and the age

A real plane index also allows the comparison with an earlier
crossing just outside the averaging interval. The coarse price at
the crossing itself uses age minus ten.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

noncomputable def recordAt (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (n u : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (t : ℝ) (ν : WhiteNoiseConfig (Pt 2)) : TripRecord n :=
  recordCode (recordExtent n) (recordExtent n) u t (convolutionDensity f σ ν) (Γ (sel ν))

noncomputable def priceAt (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (k : ℕ) (t h : ℝ) (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) : ℝ :=
  selectedCut U (boxPoint s) (exposureVariance k) (t-h) f σ Q δ W c u t
    (recordAt f σ n u Γ sel t) z

theorem priceAt_bounds (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (k : ℕ) (t h : ℝ) (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    -Q * log 4 ≤ priceAt U s f σ Q δ W c u n Γ sel k t h z ∧
      priceAt U s f σ Q δ W c u n Γ sel k t h z ≤ -Q * log δ :=
  cutPrediction_bounds hf hσ ha hb U (boxPoint s) (exposureVariance k) (t-h) hQ hδ hδ' W c u t
    (recordAt f σ n u Γ sel t z.1) z

theorem measurable_priceAt (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s Q δ W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel) (k : ℕ) (t h : ℝ) :
    Measurable (priceAt U s f σ Q δ W c u n Γ sel k t h) :=
  measurable_selectedCut hf hσ ha hb U (boxPoint s) (exposureVariance k) (t-h) Q δ W c u t
    (recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _)

theorem integrable_priceAt (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel) (k : ℕ) (t h : ℝ) :
    Integrable (priceAt U s f σ Q δ W c u n Γ sel k t h) (μ.prod (normalVector (BoxGrid M))) := by
  have hm := measurable_priceAt hf hσ ha hb U s Q δ W c u n Γ hsel k t h
  refine Integrable.of_bound hm.aestronglyMeasurable (|-Q * log 4| + |-Q * log δ|)
    (ae_of_all _ fun z => ?_)
  rw [Real.norm_eq_abs]
  obtain ⟨hl,hu⟩ := priceAt_bounds hf hσ ha hb U s hQ hδ hδ' W c u n Γ sel k t h z
  exact abs_le.mpr ⟨by linarith [neg_le_abs (-Q * log 4),abs_nonneg (-Q * log δ)],
    by linarith [le_abs_self (-Q * log δ),abs_nonneg (-Q * log 4)]⟩

theorem tripActual_priceAt (μ : Measure (WhiteNoiseConfig (Pt 2))) (ψ : ℝ → ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (i k : ℕ) (h r : ℝ) :
    tripActual μ ψ U s f σ Q δ W c u n Γ sel i k h r =
      ∫ z, ψ ((priceAt U s f σ Q δ W c u n Γ sel k (planeStart n+i) (h+r) z -
        priceAt U s f σ Q δ W c u n Γ sel k (planeStart n+i) h z) / √(exposureVariance k*r))
        ∂μ.prod (normalVector (BoxGrid M)) := rfl

end FPP3
