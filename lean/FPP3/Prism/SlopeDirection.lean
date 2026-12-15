module

public import FPP3.Prism.SteinProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variation of the projected slope along its own direction
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}
variable {D' : ι → ι → ℝ}


noncomputable def slopeDirection (J : Finset ι) (v : ι → ℝ) (D' : ι → ι → ℝ) (j : ι) : ℝ :=
  ∑ i ∈ J, v i * D' i j

theorem stripNormSq_univ (hv : ∀ i ∉ J, v i = 0) : stripNormSq J v = (∑ i, v i^2) := by
  refine Finset.sum_subset (Finset.subset_univ J) fun i _ hi => ?_
  rw [hv i hi]
  norm_num

theorem normalLinear_strip (hv : ∀ i ∉ J, v i = 0) (x : ι → ℝ) :
    normalLinear v x = ∑ i ∈ J, x i * v i := by
  refine (Finset.sum_subset (Finset.subset_univ J) fun i _ hi => ?_).symm
  rw [hv i hi,mul_zero]

omit [Fintype ι] in
theorem slopeDirection_out (hD : ∀ i ∈ J, ∀ j ∉ J, D' i j = 0) (v : ι → ℝ) (hj : j ∉ J) :
    slopeDirection J v D' j = 0 := by
  exact Finset.sum_eq_zero fun i hi => by rw [hD i hi j hj,mul_zero]

theorem slopeDirection_sq (hD : ∀ i ∈ J, ∀ j ∉ J, D' i j = 0) (hv : stripNormSq J v ≤ K) :
    (∑ i, slopeDirection J v D' i^2) ≤ K * (∑ i ∈ J, ∑ j ∈ J, D' i j^2) := by
  rw [← stripNormSq_univ (J := J) (fun _ hj => slopeDirection_out hD v hj)]
  unfold stripNormSq
  rw [Finset.sum_comm (f := fun i j => D' i j^2),Finset.mul_sum]
  refine Finset.sum_le_sum fun j _ => ?_
  exact (Finset.sum_mul_sq_le_sq_mul_sq J v (fun i => D' i j)).trans
    (mul_le_mul_of_nonneg_right hv (Finset.sum_nonneg fun _ _ => sq_nonneg _))

theorem normalLinear_slopeDirection (J : Finset ι) (v : ι → ℝ) (D' : ι → ι → ℝ) (x : ι → ℝ) :
    normalLinear (slopeDirection J v D') x = ∑ i ∈ J, v i * normalLinear (D' i) x := by
  simp only [normalLinear,slopeDirection,Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem normalLinear_swap (v w : ι → ℝ) : normalLinear v w = normalLinear w v := by
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem normalSteinD_slopeDirection (u t : ℝ) (J : Finset ι) (v : ι → ℝ)
    (D' : ι → ι → ℝ) (x : ι → ℝ) :
    normalSteinD u t v (slopeDirection J v D') x =
      ∑ i ∈ J, v i * normalSteinD u t v (D' i) x := by
  simp only [normalSteinD,normalLinear_swap v (slopeDirection J v D'),normalLinear_slopeDirection,
    Finset.mul_sum,← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by rw [normalLinear_swap (D' i) v]; ring

end FPP3
