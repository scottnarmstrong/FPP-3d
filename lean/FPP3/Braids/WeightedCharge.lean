module

public import FPP3.Braids.WeightedCancellation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weighting the two successive conditionings without sampling additional fields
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


theorem ExchangeableKernel.weighted_charge (he : ExchangeableKernel μ κ)
    (hF : Measurable F) (hA : MeasurableSet A) (hU : MeasurableSet U)
    (hf : Measurable f) (hw : Measurable w) (hB : MeasurableSet B) (hD : MeasurableSet D)
    (hf' : ∀ x, f x ∈ Icc (0:ℝ) M) (hw' : ∀ x, w x ∈ Icc (0:ℝ) c) (hc : 0 ≤ c) (hM : 0 ≤ M)
    (ht : ∀ᵐ x ∂μ, ∀ᵐ y ∂(κ x), (x,y) ∈ copyRelation F A U →
      y ∈ A ∧ κ x = κ y ∧
        (x ∉ D → 0 < f x → y ∉ B → f x = f y ∧ w x = w y)) :
    (∫ x, f x*w x * copyChance κ F A U x ∂μ) ≤
      (∫ x, f x*w x * swapChance κ F A U x ∂μ) +
        c*(∫ x in D, f x ∂μ) + (c*M)*μ.real B := by
  let g := fun x => c*(D.indicator f x)
  let h := fun x => (c*M)*eventTest B x
  have ha (x : Ω) : |f x| ≤ M := by rw [abs_of_nonneg (hf' x).1]; exact (hf' x).2
  have hi : Integrable f μ :=
    Integrable.of_bound hf.aestronglyMeasurable M (ae_of_all _ fun x => (Real.norm_eq_abs _).trans_le (ha x))
  have hg : Measurable g := (hf.indicator hD).const_mul _
  have hj : Integrable g μ := (hi.indicator hD).const_mul _
  have hg' (x : Ω) : 0 ≤ g x :=
    mul_nonneg hc (Set.indicator_nonneg (fun _ _ => (hf' _).1) _)
  have hh : Measurable h := (eventTest_measurable hB).const_mul _
  have hk : Integrable h μ := ((eventTest_unit B).integrable (eventTest_measurable hB)).const_mul _
  have hh' (x : Ω) : 0 ≤ h x := by
    by_cases h' : x ∈ B
    · simp only [h,eventTest_mem h']; positivity
    simp only [h,eventTest_notMem h',mul_zero,le_refl]
  refine le_trans (he.copy_estimate hF hA hU (f:=fun x => f x*w x) (hf.mul hw)
    (integrable_times_weight hf hw ha hw' hM) (fun x => mul_nonneg (hf' x).1 (hw' x).1)
    hg hj hg' hh hk hh' ?_) ?_
  · filter_upwards [ht] with x hx
    filter_upwards [hx] with y hy hv
    obtain ⟨h₁,h₂,h₃⟩ := hy hv
    exact copy_error hf' hw' hc hM hv h₁ h₂ h₃
  unfold g h
  rw [integral_const_mul,integral_const_mul,eventTest_integral μ hB,integral_indicator hD]

end FPP3
