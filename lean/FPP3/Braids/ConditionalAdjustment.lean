module

public import FPP3.Braids.BandProgram
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two-tube adjustment with a record-uniform lower probability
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


def AdjustmentLaw (ρ P M₀ p₀ : ℝ) (N m : ℕ) : Prop :=
  ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν → ∀ i, NearRecord ν ρ i →
  ∀ (a b : ℚ) (k : ℕ) (z : BraidSpace) (D₄ J L₀ M Λ H D δ η ε : ℝ),
    let r := i.val.2-i.val.1
    let Q := gaugeEnvelope ν ρ (stepSize i)
    let W := √(stepSize i*Q)
    TubeUnits r W Q P (100*P) J → GuideSchedule a b r k →
    TuningBudget r W Q J L₀ M Λ H D δ η ε k →
    5*M₀*Q ≤ ε/2 → 5*M₀*Q ≤ Λ → 2*k ≤ N → 100*P ≤ (2:ℝ)^m →
      BandProgram ν a b z D₄ J L₀ r P Q M H D δ η ε p₀ N k

theorem StrengthBudget.adjustment (h : StrengthBudget ρ u P₀ M₀ m)
    (hr : ρ ≤ 1/3) (hn : N * exp (-u) ≤ 1/10) :
    ∃ p₀ > 0, AdjustmentLaw ρ P₀ M₀ p₀ N m := by
  obtain ⟨H,B,p,hb,hm,hp,hh⟩ := h.strategies hr hn
  refine ⟨p,hp,?_⟩
  intro ν hν i hi a b k z D₄ J L M Λ H D δ η ε
  dsimp only
  intro hu hs hc hε hΛ hn' hm'
  have he := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hm (by norm_num : (0:ℝ) ≤ 5)) hu.range.2.1.le
  exact (hh ν hν i hi).program hu hb hs hc (he.trans hε) (he.trans hΛ) hn' hm' z D₄

theorem conditional_adjustment (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hf : PowerBound f) (hf' : ∀ᶠ t : ℝ in atTop, 1 ≤ f t)
    (hg : PowerBound g) (hm : PowerBound (fun t => (M' t:ℝ))) :
    ∃ G : ℝ → ℝ, PowerBound G ∧
    ∀ᶠ t : ℝ in atTop, ∀ N : ℕ, N * exp (-g t) ≤ 1/10 →
      ∃ p₀ > 0, AdjustmentLaw ρ (f t) (G t) p₀ N (M' t) := by
  obtain ⟨G,hG,h⟩ := uniform_strengths hρ hr hf hf' hg hm
  exact ⟨G,hG,h.mono (fun _ ht _ hn => ht.adjustment hr hn)⟩

end FPP3
