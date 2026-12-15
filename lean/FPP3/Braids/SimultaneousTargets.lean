module

public import FPP3.Braids.RoundedTargets
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single full-probability event for all real offsets
-/

public section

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


theorem inward_rational (u : ℝ) (hε : 0 < ε) :
    ∃ q : ℚ, |(q:ℝ)| ≤ |u| ∧ |(q:ℝ)-u| ≤ ε := by
  rcases lt_trichotomy u 0 with hu|rfl|hu
  · obtain ⟨q,h₁,h₂⟩ := exists_rat_btwn (lt_min hu (lt_add_of_pos_right _ hε))
    obtain ⟨h₃,h₄⟩ := lt_min_iff.mp h₂
    exact ⟨q,by rw [abs_of_neg h₃,abs_of_neg hu]; linarith only [h₁],
      by rw [abs_of_pos (sub_pos.mpr h₁)]; linarith only [h₄]⟩
  · exact ⟨0,by simp,by simpa using hε.le⟩
  obtain ⟨q,h₁,h₂⟩ := exists_rat_btwn (max_lt hu (sub_lt_self _ hε))
  obtain ⟨h₃,h₄⟩ := max_lt_iff.mp h₁
  exact ⟨q,by rw [abs_of_pos h₃,abs_of_pos hu]; exact h₂.le,
    by rw [abs_of_neg (sub_neg.mpr h₂)]; linarith only [h₄]⟩

theorem simultaneous_targets (hε : ε < ε')
    (h : ∀ f : Bool → ℚ, (∀ p, |(f p:ℝ)| ≤ D) →
      ∀ᵐ X ∂(ν : Measure RationalField),
        BandForcing ν a b E E' r P₀ Q M x₀ y₀ S₀ H δ η ε (fun p => f p) p₀ X) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ ω : Bool → ℝ, (∀ p, |ω p| ≤ D) →
      BandForcing ν a b E E' r P₀ Q M x₀ y₀ S₀ H δ η ε' ω p₀ X := by
  have hh (f : Bool → ℚ) :
      ∀ᵐ X ∂(ν : Measure RationalField), (∀ p, |(f p:ℝ)| ≤ D) →
        BandForcing ν a b E E' r P₀ Q M x₀ y₀ S₀ H δ η ε (fun p => f p) p₀ X :=
    ae_all_iff.mpr (h f)
  filter_upwards [ae_all_iff.mpr hh] with X hx
  intro ω hω
  choose f hf he using fun p => inward_rational (ω p) (sub_pos.mpr hε)
  exact (hx f (fun p => (hf p).trans (hω p))).relax le_rfl le_rfl
    (fun p => (le_sub_iff_add_le.mp (he p)))

end FPP3
