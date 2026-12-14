module

public import FPP3.Prism.ProjectionMoments
public import FPP3.Prism.BridgeLikelihood
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Linear tests of a Gaussian likelihood

The first moment is left unnormalized. This avoids any positivity
assumption on the mass of the selected atom.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {q : (ι → ℝ) → ℝ}

noncomputable def normalFirst (q : (ι → ℝ) → ℝ) (i : ι) : ℝ :=
  ∫ x, q x * x i ∂normalVector ι

theorem normal_coordinate_integrable (i : ι) :
    Integrable (fun x : ι → ℝ => x i) (normalVector ι) :=
  integrable_comp_eval (X := fun _ => ℝ) (μ := fun _ => gaussianReal 0 1) (i := i)
    (f := id) ((memLp_id_gaussianReal' 2 (by simp)).integrable (by norm_num))

theorem normal_coordinate_zero (i : ι) :
    (∫ x : ι → ℝ, x i ∂normalVector ι) = 0 := by
  have hh := preserving_integral_real (measurePreserving_eval
    (fun _ : ι => gaussianReal 0 1) i) (measurable_id (α := ℝ))
  exact hh.trans integral_id_gaussianReal

theorem normal_projection_integrable (g : ι → ℝ) :
    Integrable (fun x => ∑ i, x i * g i) (normalVector ι) :=
  integrable_finsetSum _ (fun i _ => (normal_coordinate_integrable i).mul_const _)

theorem normal_projection_zero (g : ι → ℝ) :
    (∫ x, ∑ i, x i * g i ∂normalVector ι) = 0 := by
  rw [integral_finsetSum _ (fun i _ => (normal_coordinate_integrable i).mul_const _)]
  simp only [integral_mul_const,normal_coordinate_zero,zero_mul,Finset.sum_const_zero]

theorem normal_projection_weighted (hq : UnitLikelihood q) (g : ι → ℝ) :
    (∫ x, q x * ∑ i, x i * g i ∂normalVector ι) = ∑ i, normalFirst q i * g i := by
  simp_rw [Finset.mul_sum,← mul_assoc]
  rw [integral_finsetSum _ (fun i _ =>
    (likelihood_mul_integrable hq (normal_coordinate_integrable i)).mul_const _)]
  simp only [integral_mul_const,normalFirst]

theorem normal_linear_entropy (hq : UnitLikelihood q) (g : ι → ℝ) :
    (∑ i, normalFirst q i * g i) ≤ atomInformation (normalVector ι) q +
      ((∑ i, g i^2)/2) * ∫ x, q x ∂normalVector ι := by
  obtain ⟨hi,he⟩ := projection_exponential g 1
  simp only [one_mul,one_pow] at hi he
  have hh := likelihood_gap_test hq (normal_projection_integrable g) zero_lt_one
    (by simpa only [normal_projection_zero,sub_zero,one_mul] using hi)
    (v := (∑ i, g i^2)/2)
    (by simpa only [normal_projection_zero,sub_zero,one_mul] using he.le)
  simpa only [likelihoodGap,normal_projection_zero,mul_zero,sub_zero,div_one,
    normal_projection_weighted hq] using hh

end FPP3
