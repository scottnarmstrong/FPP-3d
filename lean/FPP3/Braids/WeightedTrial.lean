module

public import FPP3.Braids.WeightedCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The uniform estimates required of a trial at any later stage
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {F : Ω → ProfilePair}
    {κ : Kernel Ω Ω} {x y : Ω} {π₀ : Equiv.Perm Bool} {p c M : ℝ}
    {V : Set (Ω × Ω)} {G : Ω × Ω → ℝ}
variable {P Q : Ω → ℝ} {e b d : ℝ} {R S : Ω → Ω → Prop}


def WeightedTrial (μ : Measure Ω) (f g : Ω → ℝ) (e : ℝ)
    (R : Ω → Ω → Prop) (P Q : Ω → ℝ) : Prop :=
  Measurable P ∧ Measurable Q ∧
  (∀ x, P x ∈ Icc (0:ℝ) 1) ∧ (∀ x, Q x ∈ Icc (0:ℝ) 1) ∧
  ∀ c : ℝ, 0 ≤ c → ∀ w : Ω → ℝ, Measurable w → (∀ x, w x ∈ Icc (0:ℝ) c) →
    (∀ x y, R x y → w x = w y) →
    |∫ x, f x*w x*P x ∂μ| ≤ c*e ∧
    (∫ x, g x*w x*Q x ∂μ) ≤ (∫ x, g x*w x*P x ∂μ) + c*e

theorem WeightedTrial.mono (h : WeightedTrial μ f g e R P Q) (he : e ≤ b)
    (hr : ∀ x y, R x y → S x y) : WeightedTrial μ f g b S P Q := by
  refine ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,?_⟩
  intro c hc w hw hv hh
  obtain ⟨hx,hy⟩ := h.2.2.2.2 c hc w hw hv (fun x y h => hh x y (hr x y h))
  have he' := mul_le_mul_of_nonneg_left he hc
  exact ⟨hx.trans he',hy.trans (add_le_add_right he' _)⟩

theorem zero_weightedTrial (μ : Measure Ω) (f g : Ω → ℝ) (he : 0 ≤ e)
    (R : Ω → Ω → Prop) :
    WeightedTrial μ f g e R (fun _ => 0) (fun _ => 0) := by
  refine ⟨measurable_const,measurable_const,fun _ => ⟨le_rfl,zero_le_one⟩,
    fun _ => ⟨le_rfl,zero_le_one⟩,?_⟩
  intro c hc w _ _ _
  simp [mul_nonneg hc he]

theorem ExchangeableKernel.trial [IsProbabilityMeasure μ] [IsMarkovKernel κ]
    (he : ExchangeableKernel μ κ)
    (hF : Measurable F) (hA : MeasurableSet A) (hU : MeasurableSet U)
    (hf : Measurable f) (hg : Measurable g) (hB : MeasurableSet B) (hD : MeasurableSet D)
    (hf' : ∀ x, |f x| ≤ M) (hg' : ∀ x, g x ∈ Icc (0:ℝ) M) (hM : 0 ≤ M)
    (h₁ : ∀ᵐ x ∂μ, ∀ᵐ y ∂(κ x), ((x,y) ∈ swapRelation F A U ↔ (y,x) ∈ swapRelation F A U) ∧
      ((x,y) ∈ swapRelation F A U → x ∉ B → y ∉ B → f x = -f y))
    (h₂ : ∀ᵐ x ∂μ, ∀ᵐ y ∂(κ x), (x,y) ∈ copyRelation F A U →
      y ∈ A ∧ κ x = κ y ∧ (x ∉ D → 0 < g x → y ∉ B → g x = g y))
    (h₃ : ∀ᵐ x ∂μ, ∀ᵐ y ∂(κ x), x ∈ A → y ∈ U → R x y) :
    WeightedTrial μ f g ((∫ x in D, g x ∂μ) + 2*M*μ.real B) R
      (swapChance κ F A U) (copyChance κ F A U) := by
  refine ⟨swapChance_measurable hF hA hU,copyChance_measurable hF hA hU,
    swapChance_bounds _ _ _ _,copyChance_bounds _ _ _ _,?_⟩
  intro c hc w hw hv hh
  constructor
  · refine le_trans (he.weighted_cancel hF hA hU hf hw hB hf' hv hc hM ?_) ?_
    · filter_upwards [h₁,h₃] with x hx hx'
      filter_upwards [hx,hx'] with y hy hy'
      exact ⟨hy.1,fun h h' h'' => ⟨hy.2 h h' h'',hh x y (hy' h.1.1 h.2.1)⟩⟩
    have hu : 0 ≤ ∫ x in D, g x ∂μ := integral_nonneg (fun x => (hg' x).1)
    linarith only [mul_nonneg hc hu]
  refine le_trans (he.weighted_charge hF hA hU hg hw hB hD hg' hv hc hM ?_) ?_
  · filter_upwards [h₂,h₃] with x hx hx'
    filter_upwards [hx,hx'] with y hy hy' h
    obtain ⟨ha,hk,hd⟩ := hy h
    exact ⟨ha,hk,fun h' h'' h''' => ⟨hd h' h'' h''',hh x y (hy' h.1 h.2.1)⟩⟩
  linarith only [mul_nonneg (mul_nonneg hc hM) (measureReal_nonneg (μ:=μ) (s:=B))]

end FPP3
