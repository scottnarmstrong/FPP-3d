module

public import FPP3.Prism.PhysicalPrefix
public import FPP3.Prism.WeightedRectangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The three information charges associated with each physical interval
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

noncomputable def prefixProxy (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (G : Set (WhiteNoiseConfig (Pt 2))) (t ρ β : ℝ) (m j k : ℕ) : ℝ :=
  recordDriftProxy μ (planePast 1 (1*t+12)) (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) (ρ*exposureVariance k)
    (driftStrip (boxPoint l) t n (β*(rowRadius n j k : ℝ)) (rowRadius n j k) m) (scaledPrefix f σ U Γ sel G t (blockRadius n m j k))

noncomputable def prefixEnergy (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (t ρ β : ℝ) (m j k : ℕ) : ℝ :=
  (ρ*exposureVariance k)*recordDriftEnergy μ (planePast 1 (1*t+12)) (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) (ρ*exposureVariance k)
    (driftStrip (boxPoint l) t n (β*(rowRadius n j k : ℝ)) (rowRadius n j k) m)

noncomputable def prefixInformation (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (t ρ : ℝ) (m j k : ℕ) : ℝ :=
  ∑ d, ∫ w, weightedExposure (windowInformation U (boxPoint l) (t+10) ρ
    (recordLikelihood μ (crossingInfo 1 t 12) (recordAt f σ n u Γ sel t) d) t n j k m w) ∂μ

theorem prefixProxy_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (G : Set (WhiteNoiseConfig (Pt 2))) (t ρ β : ℝ) (m j k : ℕ) :
    0 ≤ prefixProxy μ U l f σ u n Γ sel G t ρ β m j k :=
  recordDriftProxy_nonneg _ _ _ _ _ _ _ _ _

theorem prefixEnergy_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (t : ℝ) (hρ : 0 ≤ ρ) (β : ℝ) (m j k : ℕ) :
    0 ≤ prefixEnergy μ U l f σ u n Γ sel t ρ β m j k :=
  mul_nonneg (mul_nonneg hρ (exposureVariance_bounds k).1.le)
    (recordDriftEnergy_nonneg _ _ _ _ _ _ _ _)

theorem prefixInformation_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (t ρ : ℝ) (m j k : ℕ) :
    0 ≤ prefixInformation μ U l f σ u n Γ sel t ρ m j k := by
  refine Finset.sum_nonneg fun d _ => integral_nonneg fun w => ?_
  exact weightedExposure_nonneg (fun e => (windowInformation_bounds U (boxPoint l) (t+10) ρ
    (recordLikelihood_unit (P := μ) (D := recordAt f σ n u Γ sel t) (crossingInfo_le 1 t 12) d)
    t n j k m w e).1)

end FPP3
