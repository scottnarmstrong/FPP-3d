module

public import FPP3.Prism.GaussianShiftBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Linear and quadratic response to a Gaussian shift
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {x u v : ι → ℝ} {L R : ℝ}
variable {r h t : ℝ}

theorem normal_coordinate_memLp (i : ι) :
    MemLp (fun x : ι → ℝ => x i) 2 (normalVector ι) := by
  have hh := measurePreserving_eval (fun _ : ι => gaussianReal 0 1) i
  exact (memLp_id_gaussianReal' 2 (by simp)).comp_measurePreserving hh

theorem normalFirst_pair (hf : MemLp F 2 (normalVector ι)) (v : ι → ℝ) :
    (∫ x, (∑ i, x i * v i) * F x ∂normalVector ι) = (∑ i, normalFirst F i * v i) := by
  have hi (i : ι) : Integrable (fun x => F x * x i) (normalVector ι) :=
    hf.integrable_mul (normal_coordinate_memLp i)
  have he (x : ι → ℝ) : (∑ i, x i * v i) * F x = ∑ i, F x*x i*v i := by
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun _ _ => by ring
  simp_rw [he]
  rw [integral_finsetSum _ (fun i _ => (hi i).mul_const _)]
  simp only [integral_mul_const,normalFirst]

theorem normalTilt_remainder_memLp (v : ι → ℝ) :
    MemLp (fun x => normalTilt v x-1-(∑ i, x i * v i)) 2 (normalVector ι) :=
  (normalTilt_centered_memLp v).sub (normal_projection_memLp v)

theorem normalTilt_remainder_mean (v : ι → ℝ) :
    (∫ x, (normalTilt v x-1-(∑ i, x i * v i)) ∂normalVector ι) = 0 := by
  rw [integral_sub ((normalTilt_centered_memLp v).integrable (by norm_num))
      (normal_projection_integrable v),
    integral_sub ((normalTilt_memLp v).integrable (by norm_num)) (integrable_const _),
    integral_const,probReal_univ,one_smul,normalTilt_mean,normal_projection_zero]
  ring

theorem normalTilt_remainder_bound (hv : (∑ i, v i^2) ≤ 1) :
    (∫ x, (normalTilt v x-1-(∑ i, x i * v i))^2 ∂normalVector ι) ≤ (∑ i, v i^2)^2 := by
  rw [normalTilt_remainder]
  have hh : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  exact (abs_le.mp (abs_exp_sub_one_sub_id_le (by rwa [abs_of_nonneg hh]))).2

theorem normalVector_shift_linear (hf : MemLp F 2 (normalVector ι)) (v : ι → ℝ) :
    (∫ x, F (x+v) ∂normalVector ι) - (∫ x, F x ∂normalVector ι) - (∑ i, normalFirst F i * v i) =
      (∫ x, (normalTilt v x-1-(∑ i, x i * v i)) * F x ∂normalVector ι) := by
  have hi : Integrable (fun x => normalTilt v x * F x) (normalVector ι) :=
    (normalTilt_memLp v).integrable_mul hf
  have hj : Integrable (fun x => normalTilt v x * F x - F x) (normalVector ι) :=
    hi.sub (hf.integrable (by norm_num))
  have hk : Integrable (fun x => (∑ i, x i * v i) * F x) (normalVector ι) :=
    (normal_projection_memLp v).integrable_mul hf
  simp_rw [sub_mul,one_mul]
  rw [integral_sub hj hk,integral_sub hi (hf.integrable (by norm_num)),
    normalFirst_pair hf,normalVector_translation]

theorem normal_projection_depends (hv : ∀ i ∈ S, v i = 0) :
    DependsOn (fun x => (∑ i, x i * v i)) Sᶜ := by
  intro x y he
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases hi : i ∈ S
  · rw [hv i hi,mul_zero,mul_zero]
  rw [he i hi]

theorem normalTilt_remainder_depends (hv : ∀ i ∈ S, v i = 0) :
    DependsOn (fun x => normalTilt v x-1-(∑ i, x i * v i)) Sᶜ := by
  intro x y he
  have hh : (∑ i, x i * v i) = (∑ i, y i * v i) := normal_projection_depends hv he
  simp only [normalTilt,hh]

end FPP3
