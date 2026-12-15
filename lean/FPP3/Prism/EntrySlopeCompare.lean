module

public import FPP3.Prism.EntrySlopeGap
public import FPP3.Prism.EntryComparisonSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing exact slope comparisons at one amplitude
-/

public section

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


theorem entrySlopeGap_held_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hτ : 0 < τ) (ht : 0 < t) (ht' : t ≤ 1)
    (h₁ : ∀ x ∈ X, ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₁ x d))
    (h₃ : ∀ x ∈ X, ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₃ x d))
    (hk : 0 ≤ K) (hK₁ : ∀ x ∈ X, ∀ d w, (∑ i, g₁ x d w i^2) ≤ K)
    (hK₃ : ∀ x ∈ X, ∀ d w, (∑ i, g₃ x d w i^2) ≤ K)
    (hJ₁ : ∀ x ∈ X, ∀ d w m i, i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₁ x d w i = 0)
    (hJ₃ : ∀ x ∈ X, ∀ d w m i, i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₃ x d w i = 0)
    (hZ : 0 < Z) (hs : (π/2)^2 * (Z * (24*(16*τ^2*K))) ≤ 1 / 12)
    (hi : (∑ x ∈ X, prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1) ≤ arrayVolume n * Z)
    (he : (∑ x ∈ X, entryMarkChange μ U l f σ u n Γ sel g₁ (heldSlope (n := n) g₃) x) ≤ arrayVolume n * E) :
    (∑ x ∈ X, |entrySlopeGap μ U l f σ u n Γ sel τ t g₁ x -
      entrySlopeGap μ U l f σ u n Γ sel τ t g₃ x|) ≤
      arrayVolume n * ((1+34*(16*(π/2)^2*(τ^2+K))*E)*√Z) * √t := by
  have hh (x) (hx : x ∈ X) (d) :
      Measurable[(crossingInfo 1 (entryPlane n x) 12).prod
        (inferInstance : MeasurableSpace (BoxGrid M → ℝ))]
        (Function.uncurry (heldSlope (n := n) g₃ x d)) := by
    let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 (entryPlane n x) 12
    exact (h₃ x hx d).comp measurable_fst
  refine le_trans (le_of_eq ?_) (entryComparison_sum hμ hU hl hf hσ ha hb hsel hτ ht ht'
    h₁ hh hk hK₁ (fun x hx d w _ => hK₃ x hx d w)
    hJ₁ (fun x hx d w _ => hJ₃ x hx d w) hZ hs hi he)
  exact Finset.sum_congr rfl fun x hx => congrArg abs
    (entrySlopeGap_held (Γ := Γ) (u := u) (x := x) (g₁ := g₁) (g₃ := g₃)
      hμ hU hl hf hσ ha hb hsel (h₁ x hx) (h₃ x hx) τ t).symm

theorem entrySlopeGap_older_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hτ : 0 < τ) (ht : 0 < t) (ht' : t ≤ 1)
    (hx : ∀ x ∈ X, 0 < x.2.1)
    (h₁ : ∀ x ∈ X, ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₁ x d))
    (h₃ : ∀ x ∈ X, ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₃ (olderEntry 1 x) d))
    (hk : 0 ≤ K) (hK₁ : ∀ x ∈ X, ∀ d w, (∑ i, g₁ x d w i^2) ≤ K)
    (hK₃ : ∀ x ∈ X, ∀ d w, (∑ i, g₃ (olderEntry 1 x) d w i^2) ≤ K)
    (hJ₁ : ∀ x ∈ X, ∀ d w m i, i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₁ x d w i = 0)
    (hJ₃ : ∀ x ∈ X, ∀ d w m i, i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₃ (olderEntry 1 x) d w i = 0)
    (hZ : 0 < Z) (hs : (π/2)^2 * (Z * (24*(16*τ^2*K))) ≤ 1 / 12)
    (hi : (∑ x ∈ X, prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1) ≤ arrayVolume n * Z)
    (he : (∑ x ∈ X, entryMarkChange μ U l f σ u n Γ sel g₁ (olderSlope U l n g₃) x) ≤ arrayVolume n * E) :
    (∑ x ∈ X, |entrySlopeGap μ U l f σ u n Γ sel τ t g₁ x -
      entrySlopeGap μ U l f σ u n Γ sel τ (t/2) g₃ (olderEntry 1 x)|) ≤
      arrayVolume n * ((1+34*(16*(π/2)^2*(τ^2+K))*E)*√Z) * √t := by
  have hh (x) (hx' : x ∈ X) (d) :
      Measurable[(crossingInfo 1 (entryPlane n x) 12).prod
        (inferInstance : MeasurableSpace (BoxGrid M → ℝ))]
        (Function.uncurry (olderSlope U l n g₃ x d)) :=
    regional_coarseSlope (cut_observed (cellFamily_support_one hU hl)
      (le_refl (entryPlane n x+10)) _) (h₃ x hx' d)
  refine le_trans (le_of_eq ?_) (entryComparison_sum hμ hU hl hf hσ ha hb hsel hτ ht ht'
    h₁ hh hk hK₁ (fun x hx' d w y => hK₃ x hx' d _)
    hJ₁ (fun x hx' d w y => hJ₃ x hx' d _) hZ hs hi he)
  exact Finset.sum_congr rfl fun x hx' => congrArg abs
    (entrySlopeGap_older (Γ := Γ) (u := u) (x := x) (g₁ := g₁) (g₃ := g₃)
      hμ hU hl hf hσ ha hb hsel (hx x hx') (h₁ x hx') (h₃ x hx') hτ ht.le ht').symm

end FPP3
