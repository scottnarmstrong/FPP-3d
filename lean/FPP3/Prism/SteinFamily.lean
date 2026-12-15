module

public import FPP3.Prism.NormalFamily
public import FPP3.Prism.SteinDerivativeSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Common fresh-variable envelopes for the moving Stein test
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : Ω → (ι → ℝ) → ℝ} {S : Set ℝ}
    {U V : Ω → ι → ℝ} {u : ℝ} {J : Finset ι}


theorem normalFamily_coordinate (i : ι) : NormalFamily (fun (_ : Ω) x => x i) :=
  ⟨(measurable_pi_apply i).comp measurable_snd,_,(testMoments_coordinate i).abs,fun _ _ => le_rfl⟩

theorem normalFamily_linear (hV : ∀ i, BoundedTest (fun w => V w i)) :
    NormalFamily (fun w => normalLinear (V w)) :=
  normalFamily_sum _ fun i _ => (normalFamily_coordinate i).mul (normalFamily_fixed (hV i))

theorem boundedTest_projection (hV : ∀ i, BoundedTest (fun w => V w i))
    (hU : ∀ i, BoundedTest (fun w => U w i)) :
    BoundedTest (fun w => normalLinear (V w) (U w)) :=
  boundedTest_sum _ fun i _ => (hU i).mul (hV i)

theorem boundedTest_normSq (hV : ∀ i, BoundedTest (fun w => V w i)) :
    BoundedTest (fun w => ∑ i, V w i^2) := by
  simp only [sq]
  exact boundedTest_projection hV hV

theorem normalFamily_stein (ht : t ∈ Icc 0 u) (hV : ∀ i, BoundedTest (fun w => V w i)) :
    NormalFamily (fun w => normalStein u t (V w)) := by
  have hn : Measurable V := Measurable.of_eval (fun i => (hV i).1)
  refine normalFamily_bounded (boundedTest_of_bound (a := 2) ?_
    (fun z => steinKernel_coarse ht (linearNormSq_nonneg (V z.1)) _))
  unfold Function.uncurry normalStein steinKernel steinWeight normalLinear
  fun_prop

theorem normalFamily_steinX (ht : t ∈ Icc 0 u) (hV : ∀ i, BoundedTest (fun w => V w i)) :
    NormalFamily (fun w => normalSteinX u t (V w)) := by
  have hn : Measurable V := Measurable.of_eval (fun i => (hV i).1)
  refine normalFamily_bounded (boundedTest_of_bound (a := u) ?_
    (fun z => steinX_coarse ht (linearNormSq_nonneg (V z.1)) _))
  unfold Function.uncurry normalSteinX steinX steinWeight normalLinear
  fun_prop

theorem normalFamily_steinDerivative (ht : t ∈ Icc 0 u) (hV : ∀ i, BoundedTest (fun w => V w i))
    (hU : ∀ i, BoundedTest (fun w => U w i)) (i : ι) :
    NormalFamily (fun w => steinDerivative u t (V w) (U w) i) := by
  have hv : NormalFamily (fun w x => steinV u t (∑ j, V w j^2) (normalLinear (V w) x)) := by
    have hn : Measurable V := Measurable.of_eval (fun i => (hV i).1)
    refine normalFamily_bounded (boundedTest_of_bound (a := u^2) ?_
      (fun z => steinV_bound ht (linearNormSq_nonneg (V z.1)) _))
    unfold Function.uncurry steinV steinWeight normalLinear
    fun_prop
  have hx := normalFamily_steinX ht hV
  have hd := (hv.mul (normalFamily_fixed ((boundedTest_projection hV hU).const_mul 2))).add
    (hx.mul (normalFamily_linear hU))
  exact (((normalFamily_coordinate i).mul (normalFamily_stein ht hV)).add hd).sub
    (hx.mul (normalFamily_fixed (hV i)))

end FPP3
