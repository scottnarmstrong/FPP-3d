module

public import FPP3.Prism.SteinBounds
public import FPP3.Prism.PairJacobian
public import FPP3.Prism.NormalCosineTaylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stein kernels evaluated at the first Gaussian projection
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


noncomputable def normalStein (u t : ℝ) (v x : ι → ℝ) : ℝ :=
  steinKernel u t (∑ i, v i^2) (normalLinear v x)

noncomputable def normalSteinX (u t : ℝ) (v x : ι → ℝ) : ℝ :=
  steinX u t (∑ i, v i^2) (normalLinear v x)

noncomputable def normalSteinD (u t : ℝ) (v w x : ι → ℝ) : ℝ :=
  steinV u t (∑ i, v i^2) (normalLinear v x) * (2 * normalLinear v w) +
    normalSteinX u t v x * normalLinear w x

noncomputable def normalSteinFlow (u t : ℝ) (v x : ι → ℝ) : ℝ :=
  steinFlow u t (∑ i, v i^2) (normalLinear v x)

noncomputable def normalSteinSpeed (u t : ℝ) (v x : ι → ℝ) : ℝ :=
  steinSpeed u t (∑ i, v i^2) (normalLinear v x)

theorem linearNormSq_nonneg (v : ι → ℝ) : 0 ≤ (∑ i, v i^2) :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem bounded_normalStein (ht : t ∈ Icc 0 u) (v : ι → ℝ) : BoundedTest (normalStein u t v) := by
  refine boundedTest_of_bound (a := 2) ?_ (fun _ => steinKernel_coarse ht (linearNormSq_nonneg _) _)
  unfold normalStein steinKernel normalLinear
  fun_prop

theorem bounded_normalSteinX (ht : t ∈ Icc 0 u) (v : ι → ℝ) : BoundedTest (normalSteinX u t v) := by
  refine boundedTest_of_bound (a := u) ?_ (fun _ => steinX_coarse ht (linearNormSq_nonneg _) _)
  unfold normalSteinX steinX normalLinear
  fun_prop

theorem moments_normalSteinD (ht : t ∈ Icc 0 u) (v w : ι → ℝ) :
    TestMoments (normalVector ι) (normalSteinD u t v w) := by
  have hh : BoundedTest (fun x => steinV u t (∑ i, v i^2) (normalLinear v x)) := by
    refine boundedTest_of_bound (a := u^2) ?_ (fun _ => steinV_bound ht (linearNormSq_nonneg _) _)
    unfold steinV normalLinear
    fun_prop
  exact ((hh.moments _).mul_const _).add (((bounded_normalSteinX ht v).moments _).mul
    (testMoments_linear w))

theorem moments_normalSteinFlow (u t : ℝ) (v : ι → ℝ) :
    TestMoments (normalVector ι) (normalSteinFlow u t v) := by
  have hh : BoundedTest (fun x => sin (t * normalLinear v x)) :=
    boundedTest_of_bound (continuous_sin.measurable.comp
      ((testMoments_linear v).1.const_mul t)) (fun _ => abs_sin_le_one _)
  exact ((hh.moments _).const_mul _).sub ((testMoments_linear v).const_mul _)

theorem moments_normalSteinSpeed (ht : t ∈ Icc 0 u) (v : ι → ℝ) :
    TestMoments (normalVector ι) (normalSteinSpeed u t v) :=
  ((testMoments_linear v).mul ((bounded_normalStein ht v).moments _)).sub
    (((bounded_normalSteinX ht v).moments _).const_mul _)

end FPP3
