module

public import FPP3.Prism.ProjectionLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneously refining the observed block and time
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L : ℝ}
variable {J : ℕ → Set ι} {ρ R t : ℕ → ℝ}

noncomputable def projectedGap (J : ℕ → Set ι) (ρ : ℕ → ℝ) (q F : (ι → ℝ) → ℝ)
    (k : ℕ) : ℝ :=
  normalDiscrepancy (projectionLeft (J k) (ρ k)) (projectionRight (J k) (ρ k)) q F

noncomputable def projectedVariance (J : ℕ → Set ι) (ρ : ℕ → ℝ) (F : (ι → ℝ) → ℝ)
    (k : ℕ) : ℝ :=
  normalVariation (projectionLeft (J k) (ρ k)) (projectionRight (J k) (ρ k)) F

noncomputable def projectedEntropy (J : ℕ → Set ι) (ρ : ℕ → ℝ) (q : (ι → ℝ) → ℝ)
    (k : ℕ) : ℝ :=
  atomInformation (normalVector ι) (normalAverage (projectionLeft (J k) (ρ k)) (projectionRight (J k) (ρ k)) q)

theorem projectedVariance_antitone (hJ : ∀ k, J k ⊆ J (k+1))
    (hρ : ∀ k, 0 ≤ ρ k ∧ ρ k < 1) (hm : ∀ k, ρ (k+1) ≤ ρ k)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    Antitone (projectedVariance J ρ F) := by
  apply antitone_nat_of_succ_le
  intro k
  obtain ⟨h,h',hu,he⟩ := projection_step_product (hJ k) (hρ k).2.le
    (hρ (k+1)).1 (hm k) (hρ (k+1)).2
  exact sub_nonneg.mp ((normalVariation_step h h' hu he hL hf) ▸
    normalVariation_nonneg _ _ (normalAverage _ _ F))

theorem projectedGap_telescope (hJ : ∀ k, J k ⊆ J (k+1))
    (hρ : ∀ k, 0 ≤ ρ k ∧ ρ k < 1) (hm : ∀ k, ρ (k+1) ≤ ρ k)
    (hq : UnitLikelihood q) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hr : ∀ k, 0 ≤ R k) (hu : ∀ k, UnobservedLipSq (R k) (J k) F)
    (ht : ∀ k, 0 < t k)
    (hs : ∀ k, (π/2)^2 * ((t k)^2 * (2*(L*ρ k + R k))) ≤ 1 / 12) (K : ℕ) :
    |likelihoodGap (normalVector ι) q F - projectedGap J ρ q F 0| ≤
      √((∫ x, q x ∂normalVector ι) * projectedVariance J ρ F K) +
      (∑ k ∈ Finset.range K, projectedEntropy J ρ q (k+1) / t k) +
      (∑ k ∈ Finset.range K, 2*t k*(
        projectedVariance J ρ F k - projectedVariance J ρ F (k+1))) * (∫ x, q x ∂normalVector ι) := by
  have hh (k : ℕ) := projection_step_product (hJ k) (hρ k).2.le
    (hρ (k+1)).1 (hm k) (hρ (k+1)).2
  exact normalDiscrepancy_telescope
    (A := (fun k => projectionLeft (J k) (ρ k))) (B := (fun k => projectionRight (J k) (ρ k)))
    (C := (fun k => projectionLeft (J k) (bridgeStep (ρ k) (ρ (k+1)))))
    (D := (fun k => projectionRight (J k) (bridgeStep (ρ k) (ρ (k+1)))))
    (fun k => (hh k).2.2.1) (fun k => (hh k).2.1) (fun k => (hh k).2.2.2)
    hq hL hf
    (r := fun k => 2*(L*ρ k + R k))
    (fun k => by have := (hρ k).1; have := hr k; positivity) ht
    (fun k => projection_step_lip hL hf (hr k) (hu k) (hρ k).2.le
      (hρ (k+1)).1 (hm k) (hρ (k+1)).2 (J (k+1))) hs K

end FPP3
