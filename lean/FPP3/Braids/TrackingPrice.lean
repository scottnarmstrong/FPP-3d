module

public import FPP3.Braids.ProjectionUpdate
public import FPP3.Braids.TwoStrengths
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Controlling overshoots of a running target without a minimizing selector
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}


def TracksPrice (V : ℝ → Prop) (T D : ℝ) : Prop :=
  V (T+D) ∧ ∀ C, V C → T-D ≤ C

def TrackingStep (Q : ℝ) (B₁ : Bool → ℝ) (T₀ T₁ : ℝ) : Prop :=
  3*B₁ true*Q ≤ T₀-T₁ ∧ T₀-T₁ ≤ 5*B₁ true*Q

theorem TwoStrengths.advance (h : TwoStrengths P₀ H₁ B₁) (hq : 0 < Q)
    (ht : TrackingStep Q B₁ T₀ T₁)
    (hm : ∀ C D, C ≤ D → V₁ C → V₁ D)
    (hg : ∀ C, V₀ C → V₁ (C + (-H₁ v₀+48*P₀)*Q))
    (hb : ∀ C, V₁ C → V₀ (C + (B₁ v₀+61*P₀)*Q))
    (he : V₀ T₀ ↔ v₀ = true)
    (hl : ∀ C D, C ≤ D → V₀ C → V₀ D)
    (hw : TracksPrice V₀ T₀ (2*B₁ false*Q)) :
    TracksPrice V₁ T₁ (2*B₁ false*Q) := by
  obtain ⟨hp,h₁,h₂,h₃,h₄⟩ := h
  obtain ⟨hu,hd⟩ := ht
  have hp' := mul_pos (zero_lt_one.trans_le hp) hq
  have h₁' := mul_le_mul_of_nonneg_right h₁ hq.le
  have h₂' := mul_le_mul_of_nonneg_right h₂ hq.le
  have h₃' := congrArg (fun x => x*Q) h₃
  have h₄' := mul_le_mul_of_nonneg_right h₄ hq.le
  cases v₀
  · have hh : ¬ V₀ T₀ := fun hv => Bool.false_ne_true (he.mp hv)
    constructor
    · exact hm _ _ (by linarith only [hp',h₁',h₂',h₃',hd]) (hg _ hw.1)
    intro C hc
    have he' : T₀ < C + (B₁ false+61*P₀)*Q :=
      lt_of_not_ge (fun hu' => hh (hl _ _ hu' (hb C hc)))
    linarith only [hp',h₁',h₂',h₃',h₄',hu,he']
  constructor
  · exact hm _ _ (by linarith only [hp',h₁',h₂',h₃',h₄',hd]) (hg _ (he.mpr rfl))
  intro C hc
  have he' := hw.2 _ (hb C hc)
  linarith only [hp',h₁',h₂',hu,he']

end FPP3
