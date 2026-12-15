module

public import FPP3.Prism.AgeAbsorption
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Contact and saturation charges before dividing by the row size
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}

noncomputable def meanContact (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (b c W ε u D H L Q δ : ℝ)
    (G : Set (WhiteNoiseConfig (Pt 2))) (A : Set (Drawing (BoxGrid M))) (k : ℕ) : ℝ :=
  ∫ obs, contactError (cutError b c W ε u (drawError D H (∫ x, f x) (exposureVariance k) L (√(exposureVariance k)))) Q δ G A obs ∂μ.prod (normalVector (BoxGrid M))

noncomputable def meanFractionSq (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (k : ℕ) (t : ℝ) : ℝ :=
  ∫ obs, (selectedFraction U (boxPoint l) (exposureVariance k) f σ Q δ W c u t (recordAt f σ n u Γ sel t) obs)^2 ∂μ.prod (normalVector (BoxGrid M))

theorem meanContact_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hU : CellFamily l H I U) (hpos : ∀ x, 0 ≤ f x)
    (hD : 0 ≤ D) (hb : 0 ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hu : 0 ≤ u) (hε : 0 ≤ ε)
    (G : Set (WhiteNoiseConfig (Pt 2))) (A : Set (Drawing (BoxGrid M))) (k : ℕ) :
    0 ≤ meanContact μ f b c W ε u D H L Q δ G A k := by
  have hh := drawError_nonneg hD hU.2.1.le (integral_nonneg (μ := volume) hpos)
    (exposureVariance k) hL (sqrt_nonneg (exposureVariance k))
  exact integral_nonneg (contactError_nonneg (cutError_nonneg hb hc hW hε hu hh) hQ hδ hδ' G A)

theorem meanFractionSq_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (k : ℕ) (t : ℝ) :
    0 ≤ meanFractionSq μ U l f σ Q δ W c u n Γ sel k t :=
  integral_nonneg fun _ => sq_nonneg _

end FPP3
