module

public import FPP3.Braids.SymmetricCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reversible cancellation and a direct charge from the product of matching probabilities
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


theorem ExchangeableKernel.swap_estimate (he : ExchangeableKernel μ κ)
    (hF : Measurable F) (hA : MeasurableSet A) (hU : MeasurableSet U)
    (hf : Measurable f) (hi : Integrable f μ)
    (hg : Measurable g) (hj : Integrable g μ) (hn : ∀ x, 0 ≤ g x)
    (h : ∀ᵐ x ∂μ, ∀ᵐ y ∂(κ x), ((x,y) ∈ swapRelation F A U ↔ (y,x) ∈ swapRelation F A U) ∧
      ((x,y) ∈ swapRelation F A U → |f x + f y| ≤ g x + g y)) :
    |∫ x, f x * swapChance κ F A U x ∂μ| ≤ ∫ x, g x ∂μ := by
  have hV := swapRelation_measurable hF hA hU
  rw [← swapRelation_integral κ hF hA hU hi]
  refine he.signed (relationCost_measurable hV hf) (relationCost_integrable κ hV hi) hg hj ?_
  filter_upwards [h] with x hx
  filter_upwards [hx] with y hy
  by_cases hv : (x,y) ∈ swapRelation F A U
  · rw [relationCost,indicator_of_mem hv,indicator_of_mem (hy.1.mp hv)]
    exact hy.2 hv
  rw [relationCost,indicator_of_notMem hv,indicator_of_notMem (hy.1.not.mp hv),add_zero,abs_zero]
  exact add_nonneg (hn _) (hn _)

omit [IsProbabilityMeasure μ] [IsMarkovKernel κ] in
theorem integrable_times_unit (hf : Integrable f μ) (hg : Measurable g)
    (h : ∀ x, g x ∈ Icc (0:ℝ) 1) : Integrable (fun x => f x * g x) μ := by
  refine hf.mono (hf.aestronglyMeasurable.mul hg.aestronglyMeasurable) (ae_of_all _ fun x => ?_)
  rw [norm_mul,Real.norm_of_nonneg (h x).1]
  exact mul_le_of_le_one_right (norm_nonneg _) (h x).2

theorem ExchangeableKernel.copy_estimate (he : ExchangeableKernel μ κ)
    (hF : Measurable F) (hA : MeasurableSet A) (hU : MeasurableSet U)
    (hf : Measurable f) (hi : Integrable f μ) (hn : ∀ x, 0 ≤ f x)
    (hg : Measurable g) (hj : Integrable g μ) (hg' : ∀ x, 0 ≤ g x)
    (hh : Measurable h) (hk : Integrable h μ) (hh' : ∀ x, 0 ≤ h x)
    (ht : ∀ᵐ x ∂μ, ∀ᵐ y ∂(κ x), (x,y) ∈ copyRelation F A U →
      f x * profileAtom κ F U swapPerm x ≤ f y * swapChance κ F A U y + g x + h y) :
    (∫ x, f x * copyChance κ F A U x ∂μ) ≤
      (∫ x, f x * swapChance κ F A U x ∂μ) + (∫ x, g x ∂μ) + ∫ x, h x ∂μ := by
  have hV := copyRelation_measurable hF hA hU
  have ha := profileAtom_measurable (κ:=κ) hF hU swapPerm
  have hb := swapChance_measurable (κ:=κ) hF hA hU
  have h₁ := integrable_times_unit hi ha (profileAtom_bounds _ _ _)
  have h₂ := integrable_times_unit hi hb (swapChance_bounds _ _ _ _)
  refine le_trans ?_ (he.charge (relationCost_measurable hV (hf.mul ha))
    (relationCost_integrable κ hV h₁) (hf.mul hb) h₂ hg hj hh hk ?_)
  · rw [relationCost_integral (f:=f * profileAtom κ F U swapPerm) κ hV h₁]
    refine le_of_eq (integral_congr_ae (ae_of_all _ fun x => ?_))
    dsimp only [Pi.mul_apply]
    rw [← copyRelation_mass]
    ring
  filter_upwards [ht] with x hx
  filter_upwards [hx] with y hy
  by_cases hv : (x,y) ∈ copyRelation F A U
  · rw [relationCost,indicator_of_mem hv]
    exact hy hv
  rw [relationCost,indicator_of_notMem hv]
  exact add_nonneg (add_nonneg
    (mul_nonneg (hn _) (swapChance_bounds _ _ _ _ _).1) (hg' _)) (hh' _)

end FPP3
