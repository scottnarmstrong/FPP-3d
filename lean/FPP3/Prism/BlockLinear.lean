module

public import FPP3.Prism.LinearHeat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Projection onto linear functions supported in a prescribed coordinate block
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J B : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

noncomputable def blockCoefficient (J : Finset ι) (F : (ι → ℝ) → ℝ) : ι → ℝ :=
  (↑J : Set ι).indicator (normalFirst F)

noncomputable def blockLinear (J : Finset ι) (F : (ι → ℝ) → ℝ) :=
  normalLinear (blockCoefficient J F)

noncomputable def blockRemainder (J : Finset ι) (F : (ι → ℝ) → ℝ) (x : ι → ℝ) : ℝ :=
  F x - blockLinear J F x

noncomputable def blockEnergy (J : Finset ι) (F : (ι → ℝ) → ℝ) : ℝ :=
  ∑ i ∈ J, normalFirst F i^2

theorem blockCoefficient_mem {i : ι} (hi : i ∈ J) (F : (ι → ℝ) → ℝ) :
    blockCoefficient J F i = normalFirst F i :=
  by simp [blockCoefficient,hi]

theorem blockCoefficient_out {i : ι} (hi : i ∉ J) (F : (ι → ℝ) → ℝ) :
    blockCoefficient J F i = 0 :=
  by simp [blockCoefficient,hi]

theorem blockEnergy_nonneg (J : Finset ι) (F : (ι → ℝ) → ℝ) :
    0 ≤ blockEnergy J F :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem blockEnergy_le (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (J : Finset ι) :
    blockEnergy J F ≤ (π/2)^2*L :=
  normalFirst_local_sq (euclideanLipSq_lipschitz hL hf).continuous.measurable
    (euclideanLipSq_memLp hL hf) hL (S := ∅) (fun x y _ => hf x y)
      J (fun _ _ h => h)

theorem blockCoefficient_sq (J : Finset ι) (F : (ι → ℝ) → ℝ) :
    (∑ i, blockCoefficient J F i^2) = blockEnergy J F := by
  rw [← Finset.sum_subset (Finset.subset_univ J)
    (show ∀ i ∈ Finset.univ, i ∉ J → blockCoefficient J F i^2 = 0 from
      fun _ _ hi => by rw [blockCoefficient_out hi,zero_pow (by decide : 2 ≠ 0)])]
  exact Finset.sum_congr rfl fun _ hi => by rw [blockCoefficient_mem hi]

theorem blockLinear_lip (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (J : Finset ι) :
    EuclideanLipSq ((π/2)^2*L) (blockLinear J F) := by
  have hh := normalLinear_lip (blockCoefficient J F)
  rw [blockCoefficient_sq] at hh
  exact fun x y => (hh x y).trans (mul_le_mul_of_nonneg_right (blockEnergy_le hL hf J)
    (Finset.sum_nonneg fun _ _ => sq_nonneg _))

theorem blockRemainder_lip (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (J : Finset ι) :
    EuclideanLipSq (2*(L+(π/2)^2*L)) (blockRemainder J F) :=
  euclideanLipSq_sub hf (blockLinear_lip hL hf J)

theorem blockLinear_mean (J : Finset ι) (F : (ι → ℝ) → ℝ) :
    (∫ x, blockLinear J F x ∂normalVector ι) = 0 :=
  normal_projection_zero _

theorem blockRemainder_mean (hi : MemLp F 2 (normalVector ι)) (J : Finset ι) :
    (∫ x, blockRemainder J F x ∂normalVector ι) = ∫ x, F x ∂normalVector ι := by
  have hj : Integrable (blockLinear J F) (normalVector ι) := normal_projection_integrable _
  unfold blockRemainder
  rw [integral_sub (hi.integrable (by norm_num)) hj,blockLinear_mean,sub_zero]

theorem blockLinear_square (J : Finset ι) (F : (ι → ℝ) → ℝ) :
    (∫ x, (blockLinear J F x)^2 ∂normalVector ι) = blockEnergy J F :=
  (normalLinear_square _).trans (blockCoefficient_sq _ _)

end FPP3
