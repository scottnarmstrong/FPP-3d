module

public import FPP3.Prism.SpliceEntropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian projections with diagonal weights
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}

noncomputable def normalMix (a b x y : ι → ℝ) : ι → ℝ := a*x + b*y

noncomputable def normalAverage (a b : ι → ℝ) (F : (ι → ℝ) → ℝ) (x : ι → ℝ) : ℝ :=
  ∫ y, F (normalMix a b x y) ∂normalVector ι

omit [Fintype ι] in
theorem measurable_normalMix (a b : ι → ℝ) : Measurable (Function.uncurry (normalMix a b)) :=
  (measurable_normalPair a b).fst

theorem normalMix_preserving (h : ∀ i, a i^2 + b i^2 = 1) :
    MeasurePreserving (Function.uncurry (normalMix a b))
      (normalPairLaw ι) (normalVector ι) :=
  (measurePreserving_fst (μ := normalVector ι) (ν := normalVector ι)).comp
    (normalPair_preserving h)

theorem measurable_normalAverage (a b : ι → ℝ) (hf : Measurable F) :
    Measurable (normalAverage a b F) :=
  (hf.comp (measurable_normalMix a b)).stronglyMeasurable.integral_prod_right'.measurable

theorem normalAverage_unit (a b : ι → ℝ) (hq : UnitLikelihood q) :
    UnitLikelihood (normalAverage a b q) :=
  projected_likelihood (normalVector ι)
    (likelihood_preserving (measurable_normalMix a b) hq)

theorem normalMix_integrable (h : ∀ i, a i^2 + b i^2 = 1) (hi : Integrable F (normalVector ι)) :
    Integrable (fun z => F (normalMix a b z.1 z.2)) (normalPairLaw ι) :=
  ((normalMix_preserving h).integrable_comp hi.aestronglyMeasurable).mpr hi

theorem normalAverage_integrable (h : ∀ i, a i^2 + b i^2 = 1) (hi : Integrable F (normalVector ι)) :
    Integrable (normalAverage a b F) (normalVector ι) :=
  (normalMix_integrable h hi).integral_prod_left

theorem normalAverage_integral (h : ∀ i, a i^2 + b i^2 = 1) (hf : Measurable F) (hi : Integrable F (normalVector ι)) :
    (∫ x, normalAverage a b F x ∂normalVector ι) = ∫ x, F x ∂normalVector ι := by
  unfold normalAverage
  rw [← integral_prod _ (normalMix_integrable h hi)]
  exact preserving_integral_real (normalMix_preserving h) hf

theorem normalAverage_zero (h : ∀ i, a i^2 + b i^2 = 1) (ha : ∀ i, a i = 0)
    (hf : Measurable F) (hi : Integrable F (normalVector ι)) (x : ι → ℝ) :
    normalAverage a b F x = ∫ x, F x ∂normalVector ι := by
  have he (z) : normalAverage a b F z = normalAverage a b F x := by
    have hh : a = 0 := funext ha
    simp [normalAverage,normalMix,hh]
  rw [← normalAverage_integral h hf hi]
  exact (integral_eq_const (μ := normalVector ι) (c := normalAverage a b F x)
    (ae_of_all _ he)).symm

theorem normalAverage_one (F : (ι → ℝ) → ℝ) : normalAverage 1 0 F = F := by
  funext x
  simp [normalAverage,normalMix]

end FPP3
