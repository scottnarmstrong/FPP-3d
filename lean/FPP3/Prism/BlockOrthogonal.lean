module

public import FPP3.Prism.BlockLinear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bookkeeping for the linear and nonlinear orthogonal projections
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J B : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}

theorem blockRemainder_memLp (hi : MemLp F 2 (normalVector ι)) (J : Finset ι) :
    MemLp (blockRemainder J F) 2 (normalVector ι) :=
  hi.sub (normal_projection_memLp _)

theorem blockRemainder_first (hi : MemLp F 2 (normalVector ι)) (J : Finset ι) (i : ι) :
    normalFirst (blockRemainder J F) i = normalFirst F i - blockCoefficient J F i := by
  have hj : MemLp (blockLinear J F) 2 (normalVector ι) := normal_projection_memLp _
  unfold blockRemainder
  rw [normalFirst_sub hi hj,blockLinear,normalFirst_linear]

theorem blockRemainder_first_zero (hi : MemLp F 2 (normalVector ι)) {i : ι} (hi' : i ∈ J) :
    normalFirst (blockRemainder J F) i = 0 := by
  rw [blockRemainder_first hi,blockCoefficient_mem hi',sub_self]

theorem blockRemainder_orthogonal (hi : MemLp F 2 (normalVector ι)) (J : Finset ι) :
    (∫ x, blockLinear J F x * blockRemainder J F x ∂normalVector ι) = 0 := by
  rw [show (∫ x, blockLinear J F x * blockRemainder J F x ∂normalVector ι) = _
    from normalFirst_pair (blockRemainder_memLp hi J) (blockCoefficient J F)]
  refine Finset.sum_eq_zero fun i _ => ?_
  by_cases hh : i ∈ J
  · rw [blockRemainder_first_zero hi hh,zero_mul]
  rw [blockCoefficient_out hh,mul_zero]

theorem blockRemainder_square (hi : MemLp F 2 (normalVector ι)) (J : Finset ι) :
    (∫ x, blockRemainder J F x ^ 2 ∂normalVector ι) =
      (∫ x, F x^2 ∂normalVector ι) - blockEnergy J F := by
  have he : (∑ i, normalFirst F i * blockCoefficient J F i) = blockEnergy J F := by
    rw [← blockCoefficient_sq]
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases hh : i ∈ J
    · rw [blockCoefficient_mem hh,sq]
    rw [blockCoefficient_out hh,mul_zero,zero_pow (by decide : 2 ≠ 0)]
  have hh := normalLinear_orthogonal hi (blockCoefficient J F)
  rw [he,blockCoefficient_sq] at hh
  exact hh.trans (by ring)

theorem blockRemainder_variance (hi : MemLp F 2 (normalVector ι)) (J : Finset ι) :
    variance (blockRemainder J F) (normalVector ι) =
      variance F (normalVector ι) - blockEnergy J F := by
  rw [variance_eq_sub (blockRemainder_memLp hi J),variance_eq_sub hi]
  simp only [Pi.pow_apply,blockRemainder_mean hi,blockRemainder_square hi]
  ring

end FPP3
