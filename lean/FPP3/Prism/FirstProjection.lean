module

public import FPP3.Prism.GlobalSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Orthogonal projection onto the linear Gaussian functions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

noncomputable def normalLinear (v x : ι → ℝ) : ℝ := ∑ i, x i * v i

theorem normalLinear_square (v : ι → ℝ) :
    (∫ x, normalLinear v x ^ 2 ∂normalVector ι) = (∑ i, v i^2) := by
  simpa only [one_mul,one_pow,normalLinear] using (projection_square v 1).2

theorem normalFirst_sub (hf : MemLp F 2 (normalVector ι))
    (hg : MemLp G 2 (normalVector ι)) (i : ι) :
    normalFirst (fun x => F x - G x) i = normalFirst F i - normalFirst G i := by
  simp only [normalFirst,sub_mul]
  exact integral_sub (hf.integrable_mul (normal_coordinate_memLp i))
    (hg.integrable_mul (normal_coordinate_memLp i))

theorem normalLinear_orthogonal (hf : MemLp F 2 (normalVector ι)) (v : ι → ℝ) :
    (∫ x, (F x - normalLinear v x)^2 ∂normalVector ι) =
      (∫ x, F x^2 ∂normalVector ι) -
      2 * (∑ i, normalFirst F i * v i) + (∑ i, v i^2) := by
  have hg : MemLp (normalLinear v) 2 (normalVector ι) := normal_projection_memLp v
  have hi : Integrable (fun x => 2 * (normalLinear v x * F x)) (normalVector ι) :=
    (hg.integrable_mul hf).const_mul (2 : ℝ)
  have hj : Integrable (fun x => F x ^ 2 - 2 * (normalLinear v x * F x)) (normalVector ι) :=
    hf.integrable_sq.sub hi
  have he (x : ι → ℝ) : (F x - normalLinear v x)^2 =
      F x^2 - 2 * (normalLinear v x * F x) + normalLinear v x^2 := by ring
  simp_rw [he]
  rw [integral_add hj hg.integrable_sq,integral_sub hf.integrable_sq hi,
    integral_const_mul,normalLinear_square]
  rw [show (∫ x, normalLinear v x * F x ∂normalVector ι) = _ from normalFirst_pair hf v]

theorem normalFirst_bessel (hf : MemLp F 2 (normalVector ι)) :
    (∑ i, normalFirst F i^2) ≤ ∫ x, F x^2 ∂normalVector ι := by
  have h : 0 ≤ ∫ x, (F x - normalLinear (normalFirst F) x)^2 ∂normalVector ι :=
    integral_nonneg fun _ => sq_nonneg _
  rw [normalLinear_orthogonal hf] at h
  simp_rw [← sq] at h
  linarith only [h]

theorem normalFirst_distance (hf : MemLp F 2 (normalVector ι))
    (hg : MemLp G 2 (normalVector ι)) (J : Finset ι) :
    (∑ i ∈ J, (normalFirst F i - normalFirst G i)^2) ≤
      ∫ x, (F x-G x)^2 ∂normalVector ι := by
  have hh := normalFirst_bessel (F := fun x => F x - G x) (hf.sub hg)
  simp_rw [normalFirst_sub hf hg] at hh
  exact (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ J)
    (fun _ _ _ => sq_nonneg _)).trans hh

theorem normalFirst_uniform (hf : MemLp F 2 (normalVector ι))
    (hg : MemLp G 2 (normalVector ι)) (J : Finset ι)
    (h : ∀ x, (F x - G x)^2 ≤ M) :
    (∑ i ∈ J, (normalFirst F i - normalFirst G i)^2) ≤ M := by
  have hu := integral_mono (hf.sub hg).integrable_sq (integrable_const _) h
  rw [integral_const,probReal_univ,one_smul] at hu
  exact (normalFirst_distance hf hg J).trans hu

end FPP3
