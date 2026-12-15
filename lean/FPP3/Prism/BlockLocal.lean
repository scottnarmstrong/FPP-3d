module

public import FPP3.Prism.BlockLinear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local sensitivity after removing the linear projection
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J B : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

theorem blockLinear_apply (J : Finset ι) (F : (ι → ℝ) → ℝ) (x : ι → ℝ) :
    blockLinear J F x = ∑ i ∈ J, x i * normalFirst F i := by
  unfold blockLinear normalLinear
  rw [← Finset.sum_subset (Finset.subset_univ J)
    (show ∀ i ∈ Finset.univ, i ∉ J → x i * blockCoefficient J F i = 0 from
      fun _ _ hi => by rw [blockCoefficient_out hi,mul_zero])]
  exact Finset.sum_congr rfl fun _ hi => by rw [blockCoefficient_mem hi]

theorem unobservedLipSq_sub (hf : UnobservedLipSq L S F)
    (hg : UnobservedLipSq R S G) :
    UnobservedLipSq (2*(L+R)) S (fun x => F x-G x) := by
  intro x y he
  linarith only [hf x y he,hg x y he,sq_nonneg (F x - F y + (G x - G y))]

theorem blockLinear_unobserved (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hR : 0 ≤ R) (hu : UnobservedLipSq R S F) (J : Finset ι) :
    UnobservedLipSq ((π/2)^2*R) S (blockLinear J F) := by
  classical
  intro x y he
  let B := J.filter (fun i => i ∉ S)
  have he' : blockLinear J F x - blockLinear J F y = blockLinear B F x - blockLinear B F y := by
    simp only [blockLinear_apply,← Finset.sum_sub_distrib]
    refine (Finset.sum_subset (show B ⊆ J from Finset.filter_subset _ _) ?_).symm
    intro i hi hu
    have hh : i ∈ S := by
      by_contra hn
      exact hu (Finset.mem_filter.mpr ⟨hi,hn⟩)
    rw [he hh,sub_self]
  have hb : blockEnergy B F ≤ (π/2)^2 * R :=
    normalFirst_local_sq (euclideanLipSq_lipschitz hL hf).continuous.measurable
      (euclideanLipSq_memLp hL hf) hR hu B (fun _ hi => (Finset.mem_filter.mp hi).2)
  have hh := normalLinear_lip (blockCoefficient B F) x y
  rw [blockCoefficient_sq] at hh
  rw [he']
  exact hh.trans (mul_le_mul_of_nonneg_right hb (Finset.sum_nonneg fun _ _ => sq_nonneg _))

theorem blockRemainder_unobserved (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hR : 0 ≤ R) (hu : UnobservedLipSq R S F) (J : Finset ι) :
    UnobservedLipSq (2*(R+(π/2)^2*R)) S (blockRemainder J F) :=
  unobservedLipSq_sub hu (blockLinear_unobserved hL hf hR hu J)

theorem blockLinear_depends (hJ : ∀ i ∈ J, i ∈ S) (F : (ι → ℝ) → ℝ) :
    DependsOn (blockLinear J F) S := by
  intro x y he
  rw [blockLinear_apply,blockLinear_apply]
  exact Finset.sum_congr rfl fun i hi => by rw [he i (hJ i hi)]

theorem blockRemainder_depends (hJ : ∀ i ∈ J, i ∈ S) (hd : DependsOn F S) :
    DependsOn (blockRemainder J F) S := by
  intro x y he
  rw [blockRemainder,blockRemainder,hd he,blockLinear_depends hJ F he]

end FPP3
