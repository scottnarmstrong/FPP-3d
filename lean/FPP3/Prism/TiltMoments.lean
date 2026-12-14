module

public import FPP3.Prism.NormalTilt
public import FPP3.Prism.NormalLinear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moments of the finite Gaussian translation density
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {x u v : ι → ℝ} {L R : ℝ}
variable {r h t : ℝ}

theorem normalTilt_mean (v : ι → ℝ) :
    (∫ x, normalTilt v x ∂normalVector ι) = 1 := by
  simpa only [integral_const,probReal_univ,one_smul,mul_one] using
    (normalVector_translation (fun _ => 1) v).symm

theorem normalTilt_sq (v : ι → ℝ) :
    Integrable (fun x => normalTilt v x ^2) (normalVector ι) ∧
    (∫ x, normalTilt v x ^2 ∂normalVector ι) = exp (∑ i, v i^2) := by
  have hh (x : ι → ℝ) : normalTilt v x ^2 = exp (2*(∑ i, x i * v i)) / exp (∑ i, v i^2) := by
    rw [normalTilt,← exp_sub,← exp_nat_mul]
    push_cast
    ring_nf
  obtain ⟨hi,he⟩ := projection_exponential v 2
  simp_rw [hh]
  refine ⟨hi.div_const _,?_⟩
  rw [integral_div,he,← exp_sub]
  ring_nf

theorem normalTilt_memLp (v : ι → ℝ) :
    MemLp (normalTilt v) 2 (normalVector ι) :=
  (memLp_two_iff_integrable_sq (measurable_normalTilt v).aestronglyMeasurable).mpr
    (normalTilt_sq v).1

theorem normalTilt_variance (v : ι → ℝ) :
    (∫ x, (normalTilt v x-1)^2 ∂normalVector ι) = exp (∑ i, v i^2) - 1 := by
  have hi := normalTilt_memLp v
  have hh := variance_eq_integral hi.aemeasurable
  rw [variance_eq_sub hi,normalTilt_mean,one_pow] at hh
  simpa only [Pi.pow_apply,(normalTilt_sq v).2] using hh.symm

theorem normal_projection_memLp (v : ι → ℝ) :
    MemLp (fun x => (∑ i, x i * v i)) 2 (normalVector ι) := by
  apply (memLp_two_iff_integrable_sq (normal_projection_integrable v).aestronglyMeasurable).mpr
  simpa only [one_mul] using (projection_square v 1).1

theorem normalTilt_projection (v : ι → ℝ) :
    (∫ x, normalTilt v x * (∑ i, x i * v i) ∂normalVector ι) = (∑ i, v i^2) := by
  have he (x : ι → ℝ) : (∑ i, (x+v) i * v i) = (∑ i, x i * v i) + (∑ i, v i^2) := by
    simp only [Pi.add_apply,add_mul,Finset.sum_add_distrib,sq]
  rw [← normalVector_translation (fun x => (∑ i, x i * v i)) v]
  simp_rw [he]
  rw [integral_add (normal_projection_integrable v) (integrable_const _),
    normal_projection_zero,integral_const,probReal_univ,one_smul,zero_add]

theorem normalTilt_remainder (v : ι → ℝ) :
    (∫ x, (normalTilt v x-1-(∑ i, x i * v i))^2 ∂normalVector ι) = exp (∑ i, v i^2) - 1 - (∑ i, v i^2) := by
  have hi : MemLp (fun x => normalTilt v x-1) 2 (normalVector ι) :=
    (normalTilt_memLp v).sub (memLp_const 1)
  have hj := normal_projection_memLp v
  have hk : Integrable (fun x => (normalTilt v x-1)*(∑ i, x i * v i)) (normalVector ι) :=
    hi.integrable_mul hj
  have hh (x : ι → ℝ) : (normalTilt v x-1-(∑ i, x i * v i))^2 =
      (normalTilt v x-1)^2 + (∑ i, x i * v i)^2 -
      2*((normalTilt v x-1)*(∑ i, x i * v i)) := by ring
  have hu : Integrable (fun x => (normalTilt v x-1)^2 + (∑ i, x i * v i)^2) (normalVector ι) :=
    hi.integrable_sq.add hj.integrable_sq
  have he : (∫ x, (∑ i, x i * v i)^2 ∂normalVector ι) = (∑ i, v i^2) := by
    simpa only [one_mul,one_pow] using (projection_square v 1).2
  simp_rw [hh]
  rw [integral_sub hu (hk.const_mul _),integral_add hi.integrable_sq hj.integrable_sq,
    normalTilt_variance,he,integral_const_mul]
  simp_rw [sub_mul,one_mul]
  have hx : Integrable (fun x => normalTilt v x*(∑ i, x i * v i)) (normalVector ι) :=
    (normalTilt_memLp v).integrable_mul hj
  rw [integral_sub hx (normal_projection_integrable v),
    normalTilt_projection,normal_projection_zero]
  ring

end FPP3
