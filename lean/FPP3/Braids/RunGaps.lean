module

public import FPP3.Braids.PaidRun
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extending a run or paying for a new one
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
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}
variable {C₁ C₂ C₃ : ℝ} {s₃ t₃ : ℚ} {x₁ x₂ y₁ y₂ : BraidSpace}


def RunGaps (X Y : RationalField) (Φ : Bool → ℚ → BraidSpace) (J : ℝ)
    (a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace) (r : ℚ) (W : ℝ)
    (k : ℕ) (A₀ K : ℝ) : Prop :=
  ∀ i j, i < j → j < 2*k → ∀ s t, s ≤ t → ∀ w,
    BoxTouch a₀ z₀ r W i s (w s) → BoxTouch a₀ z₀ r W j t (w t) →
    ∀ C, ActionLe X w (Icc s t) s t C →
      (guideColor i = guideColor j ∧ TubeTravel Y (Φ (guideColor i)) J s t (w s) (w t) C) ∨
      K ≤ C + A₀*(guideSlot j-guideSlot i-1)

theorem PaidRun.append (h : PaidRun Y Φ J a₀ z₀ r W A₀ K i₀ j₀ s t x (w t) C₁)
    (hy : RationalComposes Y) (hb : RunBound Y Φ J a₀ z₀ r W k A₀ D)
    (hg : RunGaps X Y Φ J a₀ z₀ r W k A₀ (K+D)) (hK : 0 ≤ K)
    (hj : j₀ < i₁) (hi : i₁ < 2*k) (hs : t ≤ s₁) (ht : s₁ ≤ t₁)
    (h₁ : BoxTouch a₀ z₀ r W i₁ s₁ (w s₁)) (h₂ : BoxTouch a₀ z₀ r W i₁ t₁ y)
    (hw : ActionLe X w (Icc t s₁) t s₁ C₂)
    (hv : TubeTravel Y (Φ (guideColor i₁)) J s₁ t₁ (w s₁) y C₃) :
    PaidRun Y Φ J a₀ z₀ r W A₀ K i₀ i₁ s t₁ x y (C₁+C₂+C₃) := by
  have hh := h.lower hb (hj.trans hi) hK
  rcases hg _ _ hj hi _ _ hs _ h.2.1 h₁ _ hw with ⟨he,hf⟩|he
  · obtain ⟨hu,_,l,d,z,D₁,D₂,hil,hl,hsl,hd,hz,hc,hv',hm,hp⟩ := h
    rw [← hc] at hf
    rw [← he,← hc] at hv
    have hu' := (hv'.join hf hy hd hs le_rfl).join hv hy (hd.trans hs) ht le_rfl
    exact ⟨hu,h₂,l,d,z,D₁,_,hil,hl.trans hj.le,hsl,hd.trans (hs.trans ht),hz,hc.trans he,hu',
      by linarith only [hm],hp⟩
  obtain ⟨hu,_,l,d,z,D₁,D₂,hil,hl,hsl,hd,_⟩ := h
  exact ⟨hu,h₂,i₁,s₁,w s₁,C₁+C₂,C₃,hil.trans (hl.trans hj.le),le_rfl,
    hsl.trans (hd.trans hs),ht,h₁,rfl,hv,le_rfl,Or.inr (by linarith only [hh,he])⟩

end FPP3
