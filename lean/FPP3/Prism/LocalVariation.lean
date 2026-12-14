module

public import FPP3.Prism.LocalCauchy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dimension-free linearization in a prescribed coordinate block
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {x u v : ι → ℝ} {L R : ℝ}
variable {r h t : ℝ}

theorem normalFirst_local_pair (hf : Measurable F) (hi : MemLp F 2 (normalVector ι))
    (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hv : ∀ i ∈ S, v i = 0) :
    |(∑ i, normalFirst F i * v i)| ≤ √(∑ i, v i^2) * √((π/2)^2 * R) := by
  have hm : Measurable (fun x : ι → ℝ => (∑ i, x i * v i)) := by fun_prop
  have he : (∫ x, (∑ i, x i * v i)^2 ∂normalVector ι) = (∑ i, v i^2) := by
    simpa only [one_mul,one_pow] using (projection_square v 1).2
  have hh := local_test_cauchy hf hi hR ht hm (normal_projection_memLp v)
    (normal_projection_depends hv) (normal_projection_zero v)
  rw [normalFirst_pair hi,he] at hh
  exact hh

theorem normalFirst_local_sq (hf : Measurable F) (hi : MemLp F 2 (normalVector ι))
    (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (J : Finset ι) (hJ : ∀ i ∈ J, i ∉ S) :
    (∑ i ∈ J, normalFirst F i^2) ≤ ((π/2)^2 * R) := by
  classical
  let v : ι → ℝ := fun i => if i ∈ J then normalFirst F i else 0
  have hv (i : ι) (hi : i ∈ S) : v i = 0 := by
    have hh : i ∉ J := fun h => hJ i h hi
    simp [v,hh]
  have hv' : (∑ i, v i^2) = (∑ i ∈ J, normalFirst F i^2) := by
    simp only [v,ite_pow,zero_pow (by decide : 2 ≠ 0),← Finset.sum_filter]
    simp
  have hq : (∑ i, normalFirst F i * v i) = (∑ i ∈ J, normalFirst F i^2) := by
    simp only [v,mul_ite,mul_zero,← sq,← Finset.sum_filter]
    simp
  have hh := normalFirst_local_pair hf hi hR ht hv
  rw [hv',hq] at hh
  have he : 0 ≤ (∑ i ∈ J, normalFirst F i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  rw [abs_of_nonneg he] at hh
  rcases he.eq_or_lt with hz|hz
  · rw [← hz]; positivity
  have hu := pow_le_pow_left₀ he hh 2
  rw [mul_pow,sq_sqrt he,sq_sqrt (by positivity),sq] at hu
  exact (mul_le_mul_iff_right₀ hz).mp hu

theorem normalVector_local_linear (hf : Measurable F) (hi : MemLp F 2 (normalVector ι))
    (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hv : ∀ i ∈ S, v i = 0) (hv' : (∑ i, v i^2) ≤ 1) :
    |(∫ x, F (x+v) ∂normalVector ι) - (∫ x, F x ∂normalVector ι) - (∑ i, normalFirst F i * v i)| ≤
      (∑ i, v i^2) * √((π/2)^2 * R) := by
  have hm : Measurable (fun x => normalTilt v x-1-(∑ i, x i * v i)) :=
    ((measurable_normalTilt v).sub measurable_const).sub (by fun_prop)
  have he := local_test_cauchy hf hi hR ht hm (normalTilt_remainder_memLp v)
    (normalTilt_remainder_depends hv) (normalTilt_remainder_mean v)
  rw [normalVector_shift_linear hi]
  refine he.trans (mul_le_mul_of_nonneg_right ?_ (sqrt_nonneg _))
  rw [sqrt_le_iff]
  exact ⟨Finset.sum_nonneg fun _ _ => sq_nonneg _,normalTilt_remainder_bound hv'⟩

end FPP3
