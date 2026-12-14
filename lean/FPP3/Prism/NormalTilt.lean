module

public import FPP3.Prism.NormalDensity
public import FPP3.Prism.ProjectionMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translation of a finite product Gaussian
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {x u v : ι → ℝ} {L R : ℝ}
variable {r h t : ℝ}

noncomputable def normalTilt (v x : ι → ℝ) : ℝ :=
  exp ((∑ i, x i * v i) - (∑ i, v i^2) / 2)

theorem measurable_normalTilt (v : ι → ℝ) : Measurable (normalTilt v) := by
  unfold normalTilt
  fun_prop

theorem normalVector_integral_density (F : (ι → ℝ) → ℝ) :
    (∫ x, F x ∂normalVector ι) = ∫ x, (∏ i, gaussianPDFReal 0 1 (x i)) * F x := by
  have hm : Measurable (fun x : ι → ℝ => (∏ i, gaussianPDFReal 0 1 (x i))) :=
    Finset.measurable_prod _ fun i _ =>
      (measurable_gaussianPDFReal 0 1).comp (measurable_pi_apply i)
  have hi (x : ι → ℝ) : 0 ≤ (∏ i, gaussianPDFReal 0 1 (x i)) :=
    Finset.prod_nonneg fun _ _ => gaussianPDFReal_nonneg _ _ _
  rw [normalVector_density,integral_withDensity_eq_integral_toReal_smul hm.ennreal_ofReal
    (ae_of_all _ fun _ => ENNReal.ofReal_lt_top)]
  simp only [ENNReal.toReal_ofReal (hi _),smul_eq_mul]

theorem standard_density_shift (x v : ℝ) :
    gaussianPDFReal 0 1 (x-v) = gaussianPDFReal 0 1 x * exp (x*v-v^2/2) := by
  simp only [gaussianPDFReal,NNReal.coe_one,sub_zero,mul_one,mul_assoc,← exp_add]
  ring_nf

theorem normalTilt_density (x v : ι → ℝ) :
    (∏ i, gaussianPDFReal 0 1 ((x-v) i)) = (∏ i, gaussianPDFReal 0 1 (x i)) * normalTilt v x := by
  simp only [Pi.sub_apply,standard_density_shift,Finset.prod_mul_distrib,← exp_sum,
    Finset.sum_sub_distrib,← Finset.sum_div,normalTilt]

theorem normalVector_translation (F : (ι → ℝ) → ℝ) (v : ι → ℝ) :
    (∫ x, F (x+v) ∂normalVector ι) = ∫ x, normalTilt v x * F x ∂normalVector ι := by
  rw [normalVector_integral_density,normalVector_integral_density]
  have he (x : ι → ℝ) : (∏ i, gaussianPDFReal 0 1 (x i)) * (normalTilt v x * F x) =
      (∏ i, gaussianPDFReal 0 1 ((x-v) i)) * F x := by
    rw [normalTilt_density,mul_assoc]
  simp_rw [he]
  have hh := integral_add_right_eq_self (μ := volume)
    (fun x : ι → ℝ => (∏ i, gaussianPDFReal 0 1 ((x-v) i)) * F x) v
  simpa only [add_sub_cancel_right] using hh

end FPP3
