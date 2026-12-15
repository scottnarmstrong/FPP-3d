module

public import FPP3.Braids.AdaptiveBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing one of two strengths with an additive cost for bad outcomes
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω : Type*} {m₀ m₁ m₂ : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ] {κ : Kernel Ω Ω} [IsMarkovKernel κ]
    {A B D G F S : Set Ω} {L R : Ω → Ω → Prop} {p q C c : ℝ} {n i j : ℕ}
variable {A₀ : Bool → Set Ω} {J : Bool → Ω → Ω → Prop}


def strengthEvent (S : Set Ω) (b : Bool) : Set Ω := if b then S else Sᶜ

def chooseStrength (S : Set Ω) (J : Bool → Ω → Ω → Prop) (x y : Ω) : Prop :=
  ∃ b, x ∈ strengthEvent S b ∧ J b x y

theorem adaptive_choice (hS : MeasurableSet S)
    (h : ∀ b, AdaptiveStep μ (D ∩ strengthEvent S b) (A₀ b) (J b) p q)
    (hp : 0 < p) (hC : 0 ≤ C)
    (hR : ∀ b, AdaptiveBound μ ((D ∩ strengthEvent S b) ∩ A₀ b) R c C) :
    AdaptiveBound μ D (fun x z => ∃ y, chooseStrength S J x y ∧ R y z) (q+c) (2*C/p) := by
  intro F G hf
  have ha (b) := (h b).comp hp (hR b) hC
  have hh (b) : μ.real ((D ∩ strengthEvent S b) ∩ F) ≤
      (q+c) * μ.real (D ∩ strengthEvent S b) + C / p * μ.real G := by
    have hu := ha b (strengthEvent S b ∩ F) G (by
      rintro x ⟨hx,hx'⟩ z ⟨y,hy,hz⟩
      exact hf x hx' z ⟨y,⟨b,hx,hy⟩,hz⟩)
    apply le_trans _ hu
    exact measureReal_mono (fun _ hx => ⟨hx.1,hx.1.2,hx.2⟩)
  have hl := add_le_add (hh true) (hh false)
  simp only [strengthEvent,ite_true,Bool.false_eq_true,ite_false] at hl
  have hm := measureReal_inter_add_sdiff (μ:=μ) (s:=D) hS
  rw [Set.sdiff_eq] at hm
  have ht := measureReal_inter_add_sdiff (μ:=μ) (s:=D∩F) hS
  rw [Set.sdiff_eq,inter_right_comm D F S,inter_right_comm D F Sᶜ] at ht
  rw [← ht]
  apply hl.trans_eq
  rw [← hm]
  ring

end FPP3
