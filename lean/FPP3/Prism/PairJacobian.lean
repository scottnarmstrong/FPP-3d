module

public import FPP3.Prism.WeightedParts
public import FPP3.Prism.PairRemainder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The projection Jacobian in a Gaussian observation model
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


noncomputable def pairJacobian (J : Finset ι) (Y : (ι → ℝ) → (ι → ℝ) → ℝ)
    (w : ι → ℝ) (i : ι) : ι → ℝ :=
  (↑J : Set ι).indicator (normalSecond (Y w) i)

theorem pairJacobian_mem (hj : j ∈ J) (Y : (ι → ℝ) → (ι → ℝ) → ℝ) (w : ι → ℝ) (i : ι) :
    pairJacobian J Y w i j = normalSecond (Y w) i j := by simp [pairJacobian,hj]

theorem pairJacobian_out (hj : j ∉ J) (Y : (ι → ℝ) → (ι → ℝ) → ℝ) (w : ι → ℝ) (i : ι) :
    pairJacobian J Y w i j = 0 := by simp [pairJacobian,hj]

theorem StripTranslation.density (hy : StripTranslation J (observationDirection α) Y) :
    StripDensity α J (fun w => ∫ x, Y w x ∂normalVector ι) (fun w => normalFirst (Y w)) := by
  refine ⟨?_,fun _ hi => hy.mean hi⟩
  simpa only [mul_one] using boundedTest_integral hy.1 (testMoments_const (P := normalVector ι) 1)

theorem StripTranslation.coefficient (hy : StripTranslation J (observationDirection α) Y) (hi : i ∈ J) (j : ι) :
    DirectionalTest (observationDirection α i) (fun w => blockCoefficient J (Y w) j)
      (fun w => pairJacobian J Y w i j) := by
  by_cases hj : j ∈ J
  · simp_rw [blockCoefficient_mem hj,pairJacobian_mem hj]
    exact hy.first hi j
  simp_rw [blockCoefficient_out hj,pairJacobian_out hj]
  exact ⟨boundedTest_const _,boundedTest_const _,fun _ => hasDerivAt_const _ _⟩

theorem StripTranslation.jacobian (hy : StripTranslation J (observationDirection α) Y) :
    StripJacobian α J (fun x => blockCoefficient J (Y x)) (pairJacobian J Y) := by
  refine ⟨fun _ hi j _ => hy.coefficient hi j,fun i hi j hj => ?_⟩
  refine ⟨fun w => normalThird (Y w) i j j,?_,?_⟩
  · simp_rw [pairJacobian_mem hj]
    exact hy.second hi j j
  simp_rw [pairJacobian_mem hj,normalThird_swap _ i j]
  exact hy.second hj i j

theorem pairJacobian_remainder (hy : StripTranslation J (observationDirection α) Y)
    (hz : TestMoments (normalVector ι) (Z x)) (hd : DependsOn (Z x) (↑J : Set ι)ᶜ) :
    stripJacobianSq J (pairJacobian J Y) x ≤
      2 * ∫ z, blockRemainder J (fun z => Y x z - Z x z) z ^ 2 ∂normalVector ι := by
  refine le_trans (le_of_eq ?_) (normalSecond_remainder_energy (hy.section_moments x) hz hd)
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ hj => by rw [pairJacobian_mem hj]

end FPP3
