module

public import FPP3.Prism.ConditionalGibbs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One-step centered fluctuations and observation discrepancies
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

noncomputable def normalResidual (a b : ι → ℝ) (F : (ι → ℝ) → ℝ)
    (z : (ι → ℝ) × (ι → ℝ)) : ℝ :=
  F (normalMix a b z.1 z.2) - normalAverage a b F z.1

noncomputable def normalVariation (a b : ι → ℝ) (F : (ι → ℝ) → ℝ) : ℝ :=
  ∫ z, (normalResidual a b F z)^2 ∂normalPairLaw ι

noncomputable def normalDiscrepancy (a b : ι → ℝ) (q F : (ι → ℝ) → ℝ) : ℝ :=
  likelihoodGap (normalVector ι) (normalAverage a b q) (normalAverage a b F)

theorem measurable_normalResidual (a b : ι → ℝ) (hf : Measurable F) :
    Measurable (normalResidual a b F) :=
  (hf.comp (measurable_normalMix a b)).sub
    ((measurable_normalAverage a b hf).comp measurable_fst)

theorem normalResidual_centered (a b : ι → ℝ) (F : (ι → ℝ) → ℝ) (x : ι → ℝ)
    (hi : Integrable (fun y => F (normalMix a b x y)) (normalVector ι)) :
    (∫ y, normalResidual a b F (x,y) ∂normalVector ι) = 0 := by
  simp only [normalResidual]
  rw [integral_sub hi (integrable_const _),integral_const,probReal_univ,one_smul]
  exact sub_self _

theorem normalResidual_lip (a b : ι → ℝ) {F : (ι → ℝ) → ℝ}
    (hf : ∀ x, EuclideanLipSq R (fun y => F (normalMix a b x y))) (x : ι → ℝ) :
    EuclideanLipSq R (fun y => normalResidual a b F (x,y)) := by
  intro y z
  simp only [normalResidual,sub_sub_sub_cancel_right]
  exact hf x y z

theorem normalVariation_nonneg (a b : ι → ℝ) (F : (ι → ℝ) → ℝ) : 0 ≤ normalVariation a b F :=
  integral_nonneg fun _ => sq_nonneg _

theorem normalDiscrepancy_eq (h : ∀ i, a i^2 + b i^2 = 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hi : Integrable F (normalVector ι)) :
    normalDiscrepancy a b q F =
      (∫ x, normalAverage a b q x * normalAverage a b F x ∂normalVector ι) -
      (∫ x, q x ∂normalVector ι) * (∫ x, F x ∂normalVector ι) := by
  rw [normalDiscrepancy,likelihoodGap,normalAverage_integral h hq.1 (likelihood_integrable hq),
    normalAverage_integral h hf hi]

theorem normalMix_integral (h : ∀ i, a i^2 + b i^2 = 1) (hf : Measurable F) :
    (∫ z, F (normalMix a b z.1 z.2) ∂normalPairLaw ι) = ∫ x, F x ∂normalVector ι :=
  preserving_integral_real (normalMix_preserving h) hf

theorem normalResidual_integral (h : ∀ i, a i^2 + b i^2 = 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hi : Integrable F (normalVector ι)) :
    (∫ z, q (normalMix a b z.1 z.2) * normalResidual a b F z ∂normalPairLaw ι) =
      likelihoodGap (normalVector ι) q F - normalDiscrepancy a b q F := by
  have hh : UnitLikelihood (fun z : (ι → ℝ) × (ι → ℝ) => q (normalMix a b z.1 z.2)) :=
    likelihood_preserving (measurable_normalMix a b) hq
  have hj : Integrable (fun z : (ι → ℝ) × (ι → ℝ) => normalAverage a b F z.1)
      (normalPairLaw ι) := (normalAverage_integrable h hi).comp_fst (normalVector ι)
  have hk := likelihood_mul_integrable hh hj
  have hm : Measurable (fun x => q x * F x) := hq.1.mul hf
  simp only [normalResidual,mul_sub]
  rw [integral_sub (likelihood_mul_integrable hh (normalMix_integrable h hi)) hk,
    normalMix_integral h hm,normalPairLaw,integral_prod _ hk,
    normalDiscrepancy_eq h hq hf hi,likelihoodGap]
  simp_rw [integral_mul_const,normalAverage]
  ring

end FPP3
