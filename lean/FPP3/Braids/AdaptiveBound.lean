module

public import FPP3.Braids.OuterTransition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One step of a change of law with decisions based on the past
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω : Type*} {m₀ m₁ m₂ : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ] {κ : Kernel Ω Ω} [IsMarkovKernel κ]
    {A B D G F S : Set Ω} {L R : Ω → Ω → Prop} {p q C c : ℝ} {n i j : ℕ}


def AdaptiveBound (μ : Measure Ω) (D : Set Ω) (R : Ω → Ω → Prop) (c C : ℝ) : Prop :=
  ∀ F G, (∀ x ∈ F, ∀ y, R x y → y ∈ G) →
    μ.real (D ∩ F) ≤ c * μ.real D + C * μ.real G

def AdaptiveStep (μ : Measure Ω) (D A : Set Ω) (L : Ω → Ω → Prop) (p q : ℝ) : Prop :=
  p ≤ μ.real A ∧ μ.real (D ∩ A) = μ.real D * μ.real A ∧
  ∀ F G, (∀ x ∈ F, ∀ y, L x y → y ∈ G) →
    μ.real (D ∩ F) ≤ q * μ.real D + μ.real (D ∩ A ∩ G) / μ.real A

theorem adaptive_step (hA : MeasurableSet A) (hκ : (μ ⊗ₘ κ).snd = μ[|A])
    (h : ∀ᵐ z ∂(μ ⊗ₘ κ), z.1 ∈ D → z.2 ∈ D ∧ L z.1 z.2)
    (hp : 0 < p) (h₁ : p ≤ μ.real A)
    (h₂ : μ.real (D ∩ A) = μ.real D * μ.real A)
    (h₃ : μ.real (D ∩ (A ∩ B)) ≤ μ.real D * (q * μ.real A)) :
    AdaptiveStep μ D A (fun x y => L x y ∧ y ∉ B) p q := by
  refine ⟨h₁,h₂,fun F G hf => ?_⟩
  apply (conditional_outer_transition hA hκ h (fun x hx y hy hb => hf x hx y ⟨hy,hb⟩)).trans
  rw [add_div]
  refine add_le_add_left ?_ _
  exact (div_le_iff₀ (hp.trans_le h₁)).mpr (h₃.trans_eq (by ring))

omit [IsProbabilityMeasure μ] in
theorem AdaptiveStep.comp (h : AdaptiveStep μ D A L p q) (hp : 0 < p)
    (hR : AdaptiveBound μ (D ∩ A) R c C) (hC : 0 ≤ C) :
    AdaptiveBound μ D (fun x z => ∃ y, L x y ∧ R y z) (q+c) (C/p) := by
  intro F G hf
  let T := {y | ∀ z, R y z → z ∈ G}
  have ht := h.2.2 F T (fun x hx y hy z hz => hf x hx z ⟨y,hy,hz⟩)
  have hc := hR T G (fun _ hx => hx)
  rw [h.2.1] at hc
  have ha := hp.trans_le h.1
  have hv := div_le_div_of_nonneg_right hc ha.le
  rw [add_div,← mul_assoc c,mul_div_cancel_right₀ _ ha.ne'] at hv
  calc
    _ ≤ q * μ.real D + (c * μ.real D + C * μ.real G / μ.real A) :=
      ht.trans (add_le_add_right hv _)
    _ ≤ q * μ.real D + (c * μ.real D + C * μ.real G / p) :=
      add_le_add_right (add_le_add_right (div_le_div_of_nonneg_left
        (mul_nonneg hC measureReal_nonneg) hp h.1) _) _
    _ = _ := by ring

end FPP3
