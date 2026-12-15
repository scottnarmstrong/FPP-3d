module

public import FPP3.Braids.WeightedErrors
public import FPP3.Braids.MatchingEstimates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cancellation at a single band with any previous survival weight
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {F : Ω → ProfilePair}
    {κ : Kernel Ω Ω} {x y : Ω} {π₀ : Equiv.Perm Bool} {p c M : ℝ}
    {V : Set (Ω × Ω)} {G : Ω × Ω → ℝ}
variable [IsProbabilityMeasure μ] [IsMarkovKernel κ]


omit [IsMarkovKernel κ] in
theorem integrable_times_weight (hf : Measurable f) (hw : Measurable w)
    (hf' : ∀ x, |f x| ≤ M) (hw' : ∀ x, w x ∈ Icc (0:ℝ) c) (hM : 0 ≤ M) :
    Integrable (fun x => f x * w x) μ := by
  refine Integrable.of_bound (hf.mul hw).aestronglyMeasurable (M*c) (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_mul,abs_of_nonneg (hw' x).1]
  exact mul_le_mul (hf' x) (hw' x).2 (hw' x).1 hM

theorem ExchangeableKernel.weighted_cancel (he : ExchangeableKernel μ κ)
    (hF : Measurable F) (hA : MeasurableSet A) (hU : MeasurableSet U)
    (hf : Measurable f) (hw : Measurable w) (hB : MeasurableSet B)
    (hf' : ∀ x, |f x| ≤ M) (hw' : ∀ x, w x ∈ Icc (0:ℝ) c) (hc : 0 ≤ c) (hM : 0 ≤ M)
    (ht : ∀ᵐ x ∂μ, ∀ᵐ y ∂(κ x), ((x,y) ∈ swapRelation F A U ↔ (y,x) ∈ swapRelation F A U) ∧
      ((x,y) ∈ swapRelation F A U → x ∉ B → y ∉ B → f x = -f y ∧ w x = w y)) :
    |∫ x, f x*w x * swapChance κ F A U x ∂μ| ≤ 2*c*M*μ.real B := by
  let g := fun x => (2*c*M)*eventTest B x
  have hg : Measurable g := (eventTest_measurable hB).const_mul _
  have hj : Integrable g μ := ((eventTest_unit B).integrable (eventTest_measurable hB)).const_mul _
  have hn (x : Ω) : 0 ≤ g x := by
    by_cases h : x ∈ B
    · simp only [g,eventTest_mem h]; positivity
    simp only [g,eventTest_notMem h,mul_zero,le_refl]
  refine le_trans (he.swap_estimate hF hA hU (f:=fun x => f x*w x) (hf.mul hw)
    (integrable_times_weight hf hw hf' hw' hM) hg hj hn ?_) ?_
  · filter_upwards [ht] with x hx
    filter_upwards [hx] with y hy
    exact ⟨hy.1,fun h => swap_error hf' hw' hc hM (hy.2 h)⟩
  unfold g
  rw [integral_const_mul,eventTest_integral μ hB]

end FPP3
