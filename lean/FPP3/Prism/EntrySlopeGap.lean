module

public import FPP3.Prism.SelectedSlopeStep
public import FPP3.Prism.OlderEntry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact finite identities for testing a slope by a smoothed cosine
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
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}
variable {K : ℝ} {X : Finset (ℕ × ℕ × ℕ)}
    {g₁ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ}
    {g₂ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → BoxGrid M → ℝ}
variable {g₃ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ}


noncomputable def entrySlopeGap (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (τ t : ℝ)
    (g₁ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ) (x : ℕ × ℕ × ℕ) : ℝ :=
  recordGap μ U l f σ u n Γ sel (fun x d w => smoothedCosine τ t (g₁ x d w)) x

noncomputable def olderSlope (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l n : ℝ)
    (g₃ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ) (x : ℕ × ℕ × ℕ)
    (d : CrossingRecord (recordExtent n) (recordExtent n)) :=
  coarseSlope U (boxPoint l) (entryPlane n x+10)
    (exposureVariance (olderEntry 1 x).2.1) (g₃ (olderEntry 1 x) d)

noncomputable def heldSlope (g₃ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ) (x : ℕ × ℕ × ℕ)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) (_ : BoxGrid M → ℝ) :=
  g₃ x d' w

theorem entrySlopeGap_older (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hx : 0 < x.2.1)
    (h₁ : ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₁ x d))
    (h₃ : ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₃ (olderEntry 1 x) d))
    (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    recordGap μ U l f σ u n Γ sel (comparisonTest τ t g₁ (olderSlope U l n g₃)) x =
      entrySlopeGap μ U l f σ u n Γ sel τ t g₁ x -
      entrySlopeGap μ U l f σ u n Γ sel τ (t/2) g₃ (olderEntry 1 x) := by
  let e := entryPlane n x
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel e w = d} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  have hp := exposureVariance_bounds (olderEntry 1 x).2.1
  have hc := cut_observed (cellFamily_support_one hU hl) (le_refl (e+10))
  have he := selected_coarse_comparison hμ (cellFamily_orthogonal hU)
    hp.1 hp.2 hc hy h₁ h₃ hτ ht ht'
  rw [← olderEntry_variance hx] at he
  exact he

theorem entrySlopeGap_held (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (h₁ : ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₁ x d))
    (h₃ : ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₃ x d))
    (τ t : ℝ) :
    recordGap μ U l f σ u n Γ sel (comparisonTest τ t g₁ (heldSlope (n := n) g₃)) x =
      entrySlopeGap μ U l f σ u n Γ sel τ t g₁ x -
      entrySlopeGap μ U l f σ u n Γ sel τ t g₃ x := by
  let e := entryPlane n x
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel e w = d} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  have hp := exposureVariance_bounds x.2.1
  have hc := cut_observed (cellFamily_support_one hU hl) (le_refl (e+10)) (exposureVariance x.2.1)
  exact selected_fixed_comparison hμ (cellFamily_orthogonal hU) hp.1.le hp.2 hc hy h₁ h₃ τ t

end FPP3
