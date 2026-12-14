module

public import FPP3.Prism.MidpointSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounds on finite displacement tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {x u v : ι → ℝ} {L R : ℝ}
variable {r h t : ℝ}
variable {K α : ℝ}

noncomputable def forwardDifference (F : (ι → ℝ) → ℝ) (v x : ι → ℝ) : ℝ :=
  F (x+v) - F x

theorem euclideanLipSq_translate (hf : EuclideanLipSq L F) (v : ι → ℝ) :
    EuclideanLipSq L (fun x => F (x+v)) := by
  intro x y
  simpa only [Pi.add_apply,add_sub_add_right_eq_sub] using hf (x+v) (y+v)

theorem forwardDifference_lip (hf : EuclideanLipSq L F) (v : ι → ℝ) :
    EuclideanLipSq (4*L) (forwardDifference F v) := by
  intro x y
  unfold forwardDifference
  linarith only [hf x y,euclideanLipSq_translate hf v x y,
    sq_nonneg (F (x+v)-F (y+v)+(F x-F y))]

theorem forwardDifference_unobserved (ht : UnobservedLipSq R S F) (v : ι → ℝ) :
    UnobservedLipSq (4*R) S (forwardDifference F v) := by
  intro x y he
  have hh : EqOn (x+v) (y+v) S := by
    intro i hi
    simp only [Pi.add_apply,he hi]
  have hu := ht (x+v) (y+v) hh
  simp only [Pi.add_apply,add_sub_add_right_eq_sub] at hu
  unfold forwardDifference
  linarith only [ht x y he,hu,sq_nonneg (F (x+v)-F (y+v)+(F x-F y))]

theorem forwardDifference_abs (ht : UnobservedLipSq R S F)
    (hv : ∀ i ∈ S, v i = 0) (x : ι → ℝ) :
    |forwardDifference F v x| ≤ √(R * (∑ i, v i^2)) := by
  have he : EqOn (x+v) x S := by
    intro i hi
    simp [hv i hi]
  rw [forwardDifference,← sqrt_sq_eq_abs]
  exact sqrt_le_sqrt (by simpa only [Pi.add_apply,add_sub_cancel_left] using ht _ _ he)

theorem forwardDifference_integrable (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (v : ι → ℝ) :
    Integrable (forwardDifference F v) (normalVector ι) :=
  (euclideanLipSq_memLp (by positivity) (forwardDifference_lip hf v)).integrable (by norm_num)

theorem forwardDifference_linear (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hv : ∀ i ∈ S, v i = 0) (hv' : (∑ i, v i^2) ≤ 1) :
    |(∫ x, forwardDifference F v x ∂normalVector ι) - (∑ i, normalFirst F i * v i)| ≤
      (∑ i, v i^2) * √((π/2)^2 * R) := by
  have hi := euclideanLipSq_memLp hL hf
  have hj := (euclideanLipSq_memLp hL (euclideanLipSq_translate hf v)).integrable (by norm_num)
  unfold forwardDifference
  rw [integral_sub hj (hi.integrable (by norm_num))]
  exact normalVector_local_linear (euclideanLipSq_lipschitz hL hf).continuous.measurable
    hi hR ht hv hv'

theorem forwardDifference_signed (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hv : ∀ i ∈ S, v i = 0) (hv' : (∑ i, v i^2) ≤ 1) (hα : 0 ≤ α) (hα' : α ≤ 1) :
    -(2*α*(∑ i, v i^2)*√((π/2)^2 * R)) ≤
      α * (∫ x, forwardDifference F v x ∂normalVector ι) - (∫ x, forwardDifference F (α • v) x ∂normalVector ι) := by
  have hn : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hx : α^2 ≤ α := by nlinarith only [hα,hα']
  have hu : (∑ i, (α • v) i^2) ≤ 1 := by
    rw [shift_energy_smul]
    exact (mul_le_of_le_one_left hn (hx.trans hα')).trans hv'
  have hh := (abs_le.mp (forwardDifference_linear hL hf hR ht
    (v := α • v) (fun i hi => by simp [hv i hi]) hu)).2
  have he : (∑ i, normalFirst F i * (α • v) i) = α*(∑ i, normalFirst F i * v i) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by simp only [Pi.smul_apply,smul_eq_mul]; ring
  rw [he,shift_energy_smul] at hh
  have hl := (abs_le.mp (forwardDifference_linear hL hf hR ht hv hv')).1
  linarith only [hh,mul_le_mul_of_nonneg_left hl hα,
    mul_le_mul_of_nonneg_right hx (mul_nonneg hn (sqrt_nonneg ((π/2)^2 * R)))]

end FPP3
