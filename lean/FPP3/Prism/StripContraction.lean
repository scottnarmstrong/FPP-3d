module

public import FPP3.Prism.StripJacobian
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dimension-free control of the two density-derivative terms
-/

public section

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


omit [Fintype ι] in
theorem stripMixed_le (hm : 0 ≤ m x) (hV : ∀ i ∈ J, dm x i = m x * V x i) :
    2 * stripMixed J m dm g dg x ≤ m x * (stripNormSq J (g x) * stripNormSq J (V x)) + 3 * (m x * stripJacobianSq J dg x) := by
  let A := fun i j => dg x i j
  have he (i) (hi : i ∈ J) (j) (hj : j ∈ J) :
      2 * ((dm x j * g x i + m x * A j i) * A i j) ≤
        m x * (g x i^2 * V x j^2 + 2*A i j^2 + A j i^2) := by
    rw [hV j hj]
    nlinarith only [mul_nonneg hm (sq_nonneg (g x i*V x j - A i j)),
      mul_nonneg hm (sq_nonneg (A j i-A i j))]
  have hh := Finset.sum_le_sum (s := J) fun i hi => Finset.sum_le_sum (s := J) (he i hi)
  have hc : (∑ i ∈ J, ∑ j ∈ J, A j i^2) = ∑ i ∈ J, ∑ j ∈ J, A i j^2 := Finset.sum_comm
  simp only [← Finset.mul_sum,Finset.sum_add_distrib,← Finset.sum_mul,hc] at hh
  unfold stripMixed stripNormSq stripJacobianSq
  dsimp only [A] at hh
  linarith only [hh]

omit [Fintype ι] in
theorem stripDensity_mul_le (hm : 0 ≤ m x) (hV : ∀ i ∈ J, dm x i = m x * V x i) (t : ℝ) :
    2 * ((∑ i ∈ J, dm x i * g x i) * t) ≤ m x * (stripNormSq J (g x) * stripNormSq J (V x)) + m x * t^2 := by
  let S := ∑ i ∈ J, g x i * V x i
  have he : (∑ i ∈ J, dm x i * g x i) = m x * S := by
    unfold S
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i hi => by rw [hV i hi]; ring
  have hc : S^2 ≤ stripNormSq J (g x) * stripNormSq J (V x) :=
    Finset.sum_mul_sq_le_sq_mul_sq J (g x) (V x)
  rw [he]
  nlinarith only [mul_le_mul_of_nonneg_left hc hm,mul_nonneg hm (sq_nonneg (S-t))]

end FPP3
