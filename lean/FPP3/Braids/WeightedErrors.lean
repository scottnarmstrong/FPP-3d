module

public import FPP3.Braids.MatchingRelations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pointwise error budgets for a bounded signed observable and its mass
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


omit [IsProbabilityMeasure μ] [IsMarkovKernel κ] [MeasurableSpace Ω] in
theorem swap_error (hf : ∀ x, |f x| ≤ M) (hw : ∀ x, w x ∈ Icc (0:ℝ) c)
    (hc : 0 ≤ c) (hM : 0 ≤ M) (h : x ∉ D → y ∉ D → f x = -f y ∧ w x = w y) :
    |f x*w x + f y*w y| ≤ (2*c*M)*eventTest D x + (2*c*M)*eventTest D y := by
  have hh (u : Ω) : |f u*w u| ≤ M*c := by
    rw [abs_mul,abs_of_nonneg (hw u).1]
    exact mul_le_mul (hf u) (hw u).2 (hw u).1 hM
  have he := (abs_add_le (f x*w x) (f y*w y)).trans (add_le_add (hh x) (hh y))
  have hg (u : Ω) : 0 ≤ (2*c*M)*eventTest D u := by
    by_cases h : u ∈ D
    · rw [eventTest_mem h]; positivity
    rw [eventTest_notMem h,mul_zero]
  by_cases hx : x ∈ D
  · rw [eventTest_mem hx]
    linarith only [he,hg y]
  by_cases hy : y ∈ D
  · rw [eventTest_mem hy]
    linarith only [he,hg x]
  rw [(h hx hy).1,(h hx hy).2,neg_mul,neg_add_cancel,abs_zero]
  exact add_nonneg (hg _) (hg _)

omit [IsProbabilityMeasure μ] in
theorem copy_error (hf : ∀ x, f x ∈ Icc (0:ℝ) M) (hw : ∀ x, w x ∈ Icc (0:ℝ) c)
    (hc : 0 ≤ c) (hM : 0 ≤ M)
    (hv : (x,y) ∈ copyRelation F A U) (hy : y ∈ A) (he : κ x = κ y)
    (h : x ∉ D → 0 < f x → y ∉ B → f x = f y ∧ w x = w y) :
    (f x*w x)*profileAtom κ F U swapPerm x ≤
      (f y*w y)*swapChance κ F A U y + c*(D.indicator f x) + (c*M)*eventTest B y := by
  have h₁ := profileAtom_bounds (κ:=κ) F U swapPerm x
  have h₂ := swapChance_bounds κ F A U y
  have h₃ : 0 ≤ (f y*w y)*swapChance κ F A U y :=
    mul_nonneg (mul_nonneg (hf _).1 (hw _).1) h₂.1
  have h₄ : 0 ≤ c*(D.indicator f x) :=
    mul_nonneg hc (Set.indicator_nonneg (fun _ _ => (hf _).1) _)
  have h₅ : 0 ≤ (c*M)*eventTest B y := by
    by_cases hb : y ∈ B
    · rw [eventTest_mem hb]; positivity
    rw [eventTest_notMem hb,mul_zero]
  have h₆ := (mul_le_of_le_one_right (mul_nonneg (hf x).1 (hw x).1) h₁.2).trans
    (mul_le_mul_of_nonneg_left (hw x).2 (hf x).1)
  by_cases hx : x ∈ D
  · rw [indicator_of_mem hx]
    linarith only [h₆,h₃,h₅]
  by_cases hb : y ∈ B
  · rw [eventTest_mem hb]
    linarith only [h₃,h₄,h₆,mul_le_mul_of_nonneg_right (hf x).2 hc]
  rcases (hf x).1.eq_or_lt with h₇|h₇
  · rw [← h₇,zero_mul,zero_mul]
    exact add_nonneg (add_nonneg h₃ h₄) h₅
  rw [(h hx h₇ hb).1,(h hx h₇ hb).2,copyRelation_chance hv hy he]
  exact (le_add_of_nonneg_right h₄).trans (le_add_of_nonneg_right h₅)

end FPP3
