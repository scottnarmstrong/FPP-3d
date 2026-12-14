module

public import FPP3.Prism.TripPrices
public import FPP3.Prism.ArraySquare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing prices at an earlier and a later crossing

For age h the earlier price is coarse at depth t-h. The later
price uses the same physical cut t-h, with the ten-unit buffer
only on the earlier side.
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

noncomputable def regretAt (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (k : ℕ) (t h : ℝ) (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) : ℝ :=
  priceAt U s f σ Q δ W c u n Γ sel k (t-h) (-10) z -
    priceAt U s f σ Q δ W c u n Γ sel k t h z

noncomputable def tripRegret (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (i k : ℕ) (h r : ℝ) : ℝ :=
  ∫ z, |regretAt U s f σ Q δ W c u n Γ sel k (planeStart n+i) h z / √(exposureVariance k*r)|
    ∂μ.prod (normalVector (BoxGrid M))

noncomputable def arrayRegret (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (j : ℕ) (β : ℝ) : ℝ :=
  rowAverage n (fun i k => tripRegret μ U s f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel
    i k (β * rowRadius n j k) (rowRadius n j k))

theorem regretAt_abs_le (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (k : ℕ) (t h : ℝ) (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    |regretAt U s f σ Q δ W c u n Γ sel k t h z| ≤ priceRange Q δ := by
  obtain ⟨hl,hu⟩ := priceAt_bounds hf hσ ha hb U s hQ hδ hδ' W c u n Γ sel k (t-h) (-10) z
  obtain ⟨hl',hu'⟩ := priceAt_bounds hf hσ ha hb U s hQ hδ hδ' W c u n Γ sel k t h z
  rw [regretAt,priceRange]
  exact abs_le.mpr ⟨by linarith only [hl,hu'],by linarith only [hu,hl']⟩

theorem integrable_regretAt (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel) (k : ℕ) (t h : ℝ) :
    Integrable (regretAt U s f σ Q δ W c u n Γ sel k t h) (μ.prod (normalVector (BoxGrid M))) :=
  (integrable_priceAt μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel k (t-h) (-10)).sub
    (integrable_priceAt μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel k t h)

theorem arrayRegret_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b s n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (j : ℕ) (β : ℝ) :
    0 ≤ arrayRegret μ f σ a b s n B U Γ sel j β :=
  rowAverage_nonneg fun _ _ _ _ => integral_nonneg fun _ => abs_nonneg _

end FPP3
