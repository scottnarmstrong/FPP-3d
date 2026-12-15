module

public import FPP3.Braids.GuideAllowance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A sufficient scale criterion, simultaneous for all desired offsets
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
variable {η Δ : ℝ} {x₀ y₀ : Bool → BraidSpace}
variable {k₁ : ℕ} {a₅ b₅ : ℚ} {D₄ : ℝ}
variable {ω' : Bool → ℝ} {ε' η' δ' : ℝ} {f₀ : Bool → ℚ}
variable {Λ Δ₀ : ℝ} {S₂ S₃ : ℝ}


def TuningBudget (r : ℚ) (W Q J L₀ M Λ H D δ η ε : ℝ) (k : ℕ) : Prop :=
  0 ≤ L₀ ∧ 0 < Λ ∧ 0 ≤ M ∧ M ≤ Λ ∧ H ≤ Λ ∧ 0 ≤ D ∧ D ≤ Λ ∧
  0 < δ ∧ 0 < ε ∧ 100*Λ*δ ≤ J^2 ∧ 90*(r:ℝ)*Λ ≤ 4*Q*δ ∧ D ≤ Q*k ∧
  L₀*δ ≤ J/40 ∧ L₀*δ ≤ η/2 ∧ L₀*(10*(r:ℝ)) ≤ W ∧ 5*W ≤ η/2

theorem BoxStrategy.simultaneous (h : BoxStrategy ν r W Q H₁ B₁ p₀ N m)
    (hu : TubeUnits r W Q P₀ R J) (hb : TwoStrengths P₀ H₁ B₁)
    (hs : GuideSchedule a b r k) (hg : TubeGuides Φ a b z D₄ J L₀)
    (hc : TuningBudget r W Q J L₀ M Λ H D δ η ε k)
    (hε : 5*B₁ false*Q ≤ ε/2) (hΛ : 5*B₁ false*Q ≤ Λ)
    (hn : 2*k ≤ N) (hm : R ≤ (2:ℝ)^m) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ ω : Bool → ℝ, (∀ p, |ω p| ≤ D) →
      BandForcing ν a b (closedBall z D₄) (ball z D₄)ᶜ r P₀ Q M (fun p => Φ p a)
        (fun p => Φ p b) (targetSaving B₁ Q k) H δ η ε ω p₀ X := by
  obtain ⟨hl,hu',hM,h₀,hH,hD,hd,hδ,hε',h₁,h₂,h₃,hj,he,hW,hw⟩ := hc
  have hQ := hu.range.2.1
  obtain ⟨_,ha,_⟩ := hb.price hQ
  obtain ⟨h₄,h₅⟩ := guide_allowance hu.1 hu' hδ h₁
    (h₂.trans (mul_le_mul_of_nonneg_right ha hδ.le)) hM h₀ hH hD hd hb hQ hΛ
  have h₆ : D ≤ B₁ true*Q*k := by
    have hh : Q ≤ B₁ true*Q := by unfold slotPrice at ha; linarith only [ha]
    exact h₃.trans (mul_le_mul_of_nonneg_right hh (Nat.cast_nonneg _))
  refine simultaneous_targets (half_lt_self hε') ?_
  intro f hf
  exact h.tuning hu hb hf hs (hg.geometry hl hW) (hg.separated hl hj) (hg.ends hl he)
    h₄ hw hε h₆ (by positivity) h₅ hn hm isOpen_ball.isClosed_compl hg.outside

end FPP3
