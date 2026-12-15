module

public import FPP3.Prism.LinearReintegration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform bounds for the projected loss and the remainder second moment
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : Ω → (ι → ℝ) → ℝ} {S : Set ℝ}
    {U V : Ω → ι → ℝ} {u : ℝ} {J : Finset ι}
variable {m : Ω → ℝ} {Y : Ω → (ι → ℝ) → ℝ} {τ : ℝ}


noncomputable def blockLossPair (J : Finset ι) (τ : ℝ) (F : Ω → (ι → ℝ) → ℝ) (w : Ω) : ℝ :=
  normalLossPair τ (blockCoefficient J (F w)) (blockRemainder J (F w))

noncomputable def blockSecondMoment (J : Finset ι) (F : Ω → (ι → ℝ) → ℝ) (w : Ω) : ℝ :=
  ∫ z, blockRemainder J (F w) z ^ 2 ∂normalVector ι

theorem boundedTest_blockCoefficient (hf : BoundedTest (Function.uncurry F)) (J : Finset ι) (i : ι) :
    BoundedTest (fun w => blockCoefficient J (F w) i) := by
  by_cases hi : i ∈ J
  · simp_rw [blockCoefficient_mem hi]
    exact boundedTest_integral hf (testMoments_coordinate i)
  simp_rw [blockCoefficient_out hi]
  exact boundedTest_const _

theorem normalFamily_blockRemainder (hf : BoundedTest (Function.uncurry F)) (J : Finset ι) :
    NormalFamily (fun w => blockRemainder J (F w)) :=
  (normalFamily_bounded hf).sub (normalFamily_linear (boundedTest_blockCoefficient hf J))

theorem boundedTest_blockSecondMoment (hf : BoundedTest (Function.uncurry F)) (J : Finset ι) :
    BoundedTest (blockSecondMoment J F) := by
  have hh := normalFamily_blockRemainder hf J
  unfold blockSecondMoment
  simp only [sq]
  exact (hh.mul hh).mean

theorem boundedTest_blockLossPair (hf : BoundedTest (Function.uncurry F)) (J : Finset ι) (τ : ℝ) :
    BoundedTest (blockLossPair J τ F) := by
  have ha := normalFamily_linear (boundedTest_blockCoefficient hf J)
  have hs : NormalFamily (fun w z => sin (blockLinear J (F w) z / τ)) :=
    normalFamily_bounded (boundedTest_of_bound (continuous_sin.measurable.comp
      (ha.1.div_const τ)) (fun _ => abs_sin_le_one _))
  have hl := ((normalFamily_fixed (boundedTest_const (Ω := Ω) 2)).mul ha).sub
    ((normalFamily_fixed (boundedTest_const (Ω := Ω) (2*τ))).mul hs)
  exact (hl.mul (normalFamily_blockRemainder hf J)).mean

end FPP3
