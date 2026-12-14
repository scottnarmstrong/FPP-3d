module

public import FPP3.Prism.NormalVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variance-sensitive change of observation
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

theorem normalAverage_gibbs (h : ∀ i, a i^2 + b i^2 = 1) (hq : UnitLikelihood q)
    (hm : Measurable F) (hi : Integrable F (normalVector ι)) (hR : 0 ≤ R)
    (hf : ∀ x, EuclideanLipSq R (fun y => F (normalMix a b x y)))
    {t : ℝ} (hs : (π/2)^2 * (t^2 * R) ≤ 1 / 12) :
    t * |likelihoodGap (normalVector ι) q F - normalDiscrepancy a b q F| ≤
      atomInformation (normalVector ι) q +
      (2*t^2*normalVariation a b F) * (∫ x, q x ∂normalVector ι) := by
  have hp := normalMix_preserving h
  have hh := likelihood_preserving hp.measurable hq
  have hc := normalResidual_centered a b F
  have hu := conditional_gibbs (P := normalVector ι) hh hR (measurable_normalResidual a b hm)
    (normalResidual_lip a b hf)
    (fun x => hc x ((euclideanLipSq_memLp hR (hf x)).integrable (by norm_num))) hs
  rw [← normalResidual_integral h hq hm hi,← atomInformation_preserving hp hq,
    ← normalMix_integral h hq.1]
  exact hu

theorem normalDiscrepancy_step (h : ∀ i, a i^2 + b i^2 = 1)
    (h' : ∀ i, c i^2 + d i^2 = 1) (hu : ∀ i, u i^2 + v i^2 = 1) (he : ∀ i, a i * c i = u i)
    (hq : UnitLikelihood q) (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    normalDiscrepancy c d (normalAverage a b q) (normalAverage a b F) =
      normalDiscrepancy u v q F := by
  rw [normalDiscrepancy,normalAverage_comp_unit h h' hu he hq,
    normalAverage_comp_lip h h' hu he hL hf]
  rfl

theorem normalDiscrepancy_gibbs (h : ∀ i, a i^2 + b i^2 = 1)
    (h' : ∀ i, c i^2 + d i^2 = 1) (hu : ∀ i, u i^2 + v i^2 = 1) (he : ∀ i, a i * c i = u i)
    (hq : UnitLikelihood q) (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hR : 0 ≤ R) (hnew : ∀ x, EuclideanLipSq R (fun y => normalAverage a b F (normalMix c d x y)))
    {t : ℝ} (hs : (π/2)^2 * (t^2 * R) ≤ 1 / 12) :
    t * |normalDiscrepancy a b q F - normalDiscrepancy u v q F| ≤
      atomInformation (normalVector ι) (normalAverage a b q) +
      (2*t^2*(normalVariation u v F - normalVariation a b F)) * (∫ x, q x ∂normalVector ι) := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi := (euclideanLipSq_memLp hL hf).integrable (by norm_num)
  have hh := normalAverage_gibbs h' (normalAverage_unit a b hq)
    (measurable_normalAverage a b hm) (normalAverage_integrable h hi) hR hnew hs
  rw [normalDiscrepancy_step h h' hu he hq hL hf,
    normalVariation_step h h' hu he hL hf,normalAverage_integral h hq.1 (likelihood_integrable hq)] at hh
  exact hh

end FPP3
