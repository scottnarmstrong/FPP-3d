module

public import FPP3.Prism.FirstProjection
public import FPP3.Prism.SquareTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reduction of a vector projection to a scalar squared observable
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

noncomputable def blockNorm (J : Finset ι) (x : ι → ℝ) : ℝ := √(∑ i ∈ J, x i ^ 2)

omit [Fintype ι] in
theorem blockNorm_sq (J : Finset ι) (x : ι → ℝ) :
    blockNorm J x ^ 2 = ∑ i ∈ J, x i ^ 2 :=
  sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)

omit [Fintype ι] in
theorem blockNorm_distance (J : Finset ι) (x y : ι → ℝ) :
    (blockNorm J x - blockNorm J y)^2 ≤ ∑ i ∈ J, (x i - y i)^2 := by
  have hh : (∑ i ∈ J, x i * y i) ≤ blockNorm J x * blockNorm J y := by
    refine (le_abs_self _).trans ?_
    unfold blockNorm
    rw [← sqrt_mul (Finset.sum_nonneg fun _ _ => sq_nonneg _),← sqrt_sq_eq_abs]
    exact sqrt_le_sqrt (Finset.sum_mul_sq_le_sq_mul_sq J x y)
  have he : (∑ i ∈ J, (x i-y i)^2) =
      blockNorm J x^2 + blockNorm J y^2 - 2 * ∑ i ∈ J, x i * y i := by
    rw [blockNorm_sq,blockNorm_sq,Finset.mul_sum,← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun _ _ => by ring
  rw [he]
  linarith only [hh]

theorem normalFirstNorm_distance (hf : MemLp F 2 (normalVector ι))
    (hg : MemLp G 2 (normalVector ι)) (J : Finset ι)
    (h : ∀ x, (F x - G x)^2 ≤ M) :
    (blockNorm J (normalFirst F) - blockNorm J (normalFirst G))^2 ≤ M :=
  (blockNorm_distance _ _ _).trans (normalFirst_uniform hf hg J h)

theorem blockNorm_transfer {W : ℕ → Set ι} {H : (ι → ℝ) → ι → ℝ}
    (hw : ∀ l, W l ⊆ W (l+1)) (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hf : ∀ x y, (∑ i ∈ J, (H x i - H y i)^2) ≤ L*(∑ i, (x i - y i)^2))
    (he : 0 ≤ E) (hb : ∀ x, (∑ i ∈ J, H x i^2) ≤ E)
    (hu : ∀ l x y, EqOn x y (W l) →
      (∑ i ∈ J, (H x i - H y i)^2) ≤ (E*exposureVariance l)*(∑ i, (x i-y i)^2))
    (hs : SquareTilt E θ) :
    (∫ x, q x ∂normalVector ι) * (∫ x, (∑ i ∈ J, H x i ^ 2) ∂normalVector ι) ≤
      2 * (∫ x, q x * (∑ i ∈ J, H x i ^ 2) ∂normalVector ι) +
      2 * (weightedExposure (projectedEntropy W (fun _ => 0) q) / θ) := by
  have hh := square_transfer (F := fun x => blockNorm J (H x)) hw hq hL
    (fun x y => (blockNorm_distance _ _ _).trans (hf x y)) he
    (fun x => (blockNorm_sq J _).le.trans (hb x))
    (fun l x y h => (blockNorm_distance _ _ _).trans (hu l x y h)) hs
  simpa only [blockNorm_sq] using hh

end FPP3
