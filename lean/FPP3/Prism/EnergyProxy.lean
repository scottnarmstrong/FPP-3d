module

public import FPP3.Prism.BlockHeat
public import FPP3.Prism.SlopeProbe
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing nonlinear heat energies to two conditional marks
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J B : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {D : Finset ι} {H K P : (ι → ℝ) → ℝ} {w W : ι → ℝ}

theorem energy_proxy_three {a b c d k : ℝ} :
    (d*a-d*b)^2 ≤ 3*d^2*((a-c)^2+(b-k)^2+(c-k)^2) := by
  rw [← mul_sub,mul_pow,mul_comm (3:ℝ),mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (sq_nonneg _)
  linarith only [sq_nonneg ((a-c)+(b-k)),sq_nonneg ((a-c)-(c-k)),
    sq_nonneg ((b-k)+(c-k))]

theorem heatEnergy_proxy (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (ht : 0 ≤ t) (ht' : t < 1)
    (hR : 0 ≤ R) (hg : EuclideanLipSq R G)
    (hd : DependsOn G S) (hJ : ∀ i ∈ J, i ∉ S)
    (hD : ∀ i ∈ B, i ∉ J → i ∈ D)
    (hb : ∀ i ∈ B, heatSlope t F z i = d*normalFirst H i)
    (ha : ∀ i ∈ D, heatSlope t G z i = d*normalFirst K i)
    (hp : ∀ i ∈ B, normalFirst F i = d*normalFirst P i)
    (w W : ι → ℝ) :
    heatEnergy B t (blockRemainder J (fun x => F x-G x)) z ≤
      3*d^2*(slopeError B H w+slopeError D K w+slopeError B P W+
        ∑ i ∈ B, (w i - W i)^2) := by
  classical
  let Z (i : ι) := if i ∈ D then (normalFirst K i-w i)^2 else 0
  have hz : (∑ i ∈ B, Z i) ≤ slopeError D K w := by
    unfold Z
    rw [← Finset.sum_filter]
    exact Finset.sum_le_sum_of_subset_of_nonneg (fun _ hi => (Finset.mem_filter.mp hi).2)
      (fun _ _ _ => sq_nonneg _)
  have he (i : ι) (hi : i ∈ B) :
      heatSlope t (blockRemainder J (fun x => F x-G x)) z i ^ 2 ≤ 3*d^2*
        ((normalFirst H i-w i)^2+Z i+(normalFirst P i-W i)^2+(w i-W i)^2) := by
    by_cases hj : i ∈ J
    · rw [heatSlope_remainder_new hL hf ht ht' hR hg hd hj (hJ i hj),hb i hi,hp i hi]
      refine (energy_proxy_three (c := w i) (k := W i)).trans ?_
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      have hh : 0 ≤ Z i := by unfold Z; split <;> positivity
      linarith only [hh]
    have hi' := hD i hi hj
    rw [heatSlope_remainder_old hL hf ht ht' hR hg hj,hb i hi,ha i hi']
    refine (energy_proxy_three (c := w i) (k := w i)).trans ?_
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    rw [show Z i = (normalFirst K i-w i)^2 from ite_eq_left hi']
    linarith only [sq_nonneg (normalFirst P i-W i),sq_nonneg (w i-W i)]
  refine (Finset.sum_le_sum he).trans ?_
  rw [← Finset.mul_sum,Finset.sum_add_distrib,Finset.sum_add_distrib,Finset.sum_add_distrib]
  exact mul_le_mul_of_nonneg_left
    (add_le_add_left (add_le_add_left (add_le_add_right hz _) _) _) (by positivity)

end FPP3
