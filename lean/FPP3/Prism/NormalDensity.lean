module

public import FPP3.Prism.CoordinateLaw
public import Mathlib.MeasureTheory.Integral.Pi
public import Mathlib.Analysis.Calculus.Rademacher

/-!
# Differentiability under the finite Gaussian law

Identify the product law by its ordinary real density on rectangles.
This lets us use Rademacher's theorem on the raw coordinate space
without changing the representation of observations.
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

theorem normalVector_density (ι : Type*) [Fintype ι] :
    normalVector ι = volume.withDensity (fun x : ι → ℝ =>
      ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 (x i))) := by
  apply Measure.pi_eq
  intro s hs
  rw [withDensity_apply _ (MeasurableSet.univ_pi hs),volume_pi,Measure.restrict_pi_pi]
  have hi (i : ι) : Integrable (gaussianPDFReal 0 1) (volume.restrict (s i)) :=
    (integrable_gaussianPDFReal 0 1).restrict
  have hh (i : ι) : 0 ≤ ∫ y in s i, gaussianPDFReal 0 1 y :=
    integral_nonneg (gaussianPDFReal_nonneg 0 1)
  have he := Integrable.fintype_prod (f := fun _ : ι => gaussianPDFReal 0 1)
    (μ := fun i => volume.restrict (s i)) hi
  rw [← ofReal_integral_eq_lintegral_ofReal he
    (ae_of_all _ fun _ => Finset.prod_nonneg fun _ _ => gaussianPDFReal_nonneg _ _ _),
    integral_fintype_prod_eq_prod (f := fun _ : ι => gaussianPDFReal 0 1),
    ENNReal.ofReal_prod_of_nonneg (fun i _ => hh i)]
  simp_rw [gaussianReal_apply_eq_integral 0 (one_ne_zero : (1 : ℝ≥0) ≠ 0)]

theorem normalVector_absolutelyContinuous (ι : Type*) [Fintype ι] :
    normalVector ι ≪ volume := by
  rw [normalVector_density]
  exact withDensity_absolutelyContinuous _ _

theorem normalVector_ae_differentiableAt {F : (ι → ℝ) → ℝ} {C : ℝ≥0}
    (hF : LipschitzWith C F) : ∀ᵐ x ∂normalVector ι, DifferentiableAt ℝ F x :=
  (normalVector_absolutelyContinuous ι).ae_le hF.ae_differentiableAt

end FPP3
