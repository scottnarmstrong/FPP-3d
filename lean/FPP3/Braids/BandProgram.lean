module

public import FPP3.Braids.TuningBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform lower and upper bounds on the deterministic saving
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


def BandProgram (ν : ProbabilityMeasure RationalField) (a b : ℚ) (z : BraidSpace)
    (D₄ J L₀ : ℝ) (r : ℚ) (P Q M H D δ η ε p₀ : ℝ) (N k : ℕ) : Prop :=
  ∃ S₀, 4*Q*k ≤ S₀ ∧ S₀ ≤ ε*N ∧
    ∀ Φ, TubeGuides Φ a b z D₄ J L₀ →
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ ω : Bool → ℝ, (∀ p, |ω p| ≤ D) →
      BandForcing ν a b (closedBall z D₄) (ball z D₄)ᶜ r P Q M (fun p => Φ p a)
        (fun p => Φ p b) S₀ H δ η ε ω p₀ X

theorem BoxStrategy.program (h : BoxStrategy ν r W Q H₁ B₁ p₀ N m)
    (hu : TubeUnits r W Q P₀ R J) (hb : TwoStrengths P₀ H₁ B₁)
    (hs : GuideSchedule a b r k) (hc : TuningBudget r W Q J L₀ M Λ H D δ η ε k)
    (hε : 5*B₁ false*Q ≤ ε/2) (hΛ : 5*B₁ false*Q ≤ Λ)
    (hn : 2*k ≤ N) (hm : R ≤ (2:ℝ)^m) (z : BraidSpace) (D₄ : ℝ) :
    BandProgram ν a b z D₄ J L₀ r P₀ Q M H D δ η ε p₀ N k := by
  obtain ⟨hp,hl,hb'⟩ := hb.price hu.range.2.1
  refine ⟨targetSaving B₁ Q k,mul_le_mul_of_nonneg_right hl (Nat.cast_nonneg _),?_,?_⟩
  · have hh : slotPrice B₁ Q ≤ ε := by linarith only [hp,hb',hε]
    have he : (k:ℝ) ≤ N := by exact_mod_cast (show k ≤ N by omega)
    exact mul_le_mul hh he (Nat.cast_nonneg _) (hp.le.trans hh)
  exact fun Φ hg => h.simultaneous hu hb hs hg hc hε hΛ hn hm

end FPP3
