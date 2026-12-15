module

public import FPP3.Prism.SteinFamily
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurability and integrability of the observed projection and its derivatives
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
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}
variable {D' : ι → ι → ℝ}
variable {p p' : ℝ → ι → ℝ} {S' : Set ℝ}


theorem StripTranslation.bounded_slope (hy : StripTranslation J (observationDirection α) Y) (i : ι) :
    BoundedTest (fun w => blockCoefficient J (Y w) i) := by
  by_cases hi : i ∈ J
  · simp_rw [blockCoefficient_mem hi]
    exact boundedTest_integral hy.1 (testMoments_coordinate i)
  simp_rw [blockCoefficient_out hi]
  exact boundedTest_const _

theorem StripTranslation.bounded_jacobian (hy : StripTranslation J (observationDirection α) Y) (i j : ι) :
    BoundedTest (fun w => pairJacobian J Y w i j) := by
  by_cases hj : j ∈ J
  · simp_rw [pairJacobian_mem hj]
    exact boundedTest_integral hy.1 (testMoments_pairKernel i j)
  simp_rw [pairJacobian_out hj]
  exact boundedTest_const _

theorem StripTranslation.remainder_family (hy : StripTranslation J (observationDirection α) Y) (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ) :
    NormalFamily (fun w => blockRemainder J (fun y => Y w y - Z w y)) := by
  have he (w : ι → ℝ) :
      blockCoefficient J (fun y => Y w y - Z w y) = blockCoefficient J (Y w) :=
    blockCoefficient_remove (hy.section_moments w) ((normalFamily_bounded hz).slice w) (hd w)
  unfold blockRemainder blockLinear
  simp_rw [he]
  exact ((normalFamily_bounded hy.1).sub (normalFamily_bounded hz)).sub
    (normalFamily_linear hy.bounded_slope)

end FPP3
