module

public import FPP3.Braids.StableCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Accounting for exceptional mass through measurable covers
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}
variable {M₄ : ℝ}
variable {G₂ G₃ : MeshSite ν (1/5) n → RationalField → Prop}
    {E₃ : MeshSite ν (1/5) n → Set RationalField}


noncomputable def meshBill (n : ℕ) (d B η γ C : ℝ) :=
  massCeiling n d B * (C * (n:ℝ) * (dyadicSize n)^(γ-((51:ℝ)/20)*η))

def MeshLoss (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ : ℝ)
    (p e : BraidSpace) (d B : ℝ) (P₁ P₂ : RationalField → RationalTrajectory)
    (Q : ℝ) (G : MeshSite ν (1/5) n → RationalField → Prop) :=
  ∃ E : MeshSite ν (1/5) n → Set RationalField, (∀ o, MeasurableSet (E o)) ∧
  occupiedMass ν n ℓ p e d B P₁ P₂ E ≤ Q ∧
  ∀ o X, X ∉ E o → 0 < meshMass ν n ℓ p e d B P₁ P₂ o X → G o X

theorem MeshLoss.mono (h : MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ Q G₂)
    (hQ : Q ≤ D) (hh : ∀ o X, G₂ o X → G₃ o X) :
    MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ D G₃ := by
  obtain ⟨E,he,hc,hg⟩ := h
  exact ⟨E,he,hc.trans hQ,fun o X hx hp => hh o X (hg o X hx hp)⟩

theorem occupiedMass_union (h₁ : Measurable P₁) (h₂ : Measurable P₂)
    (hd : 0 ≤ d) (hB : 0 ≤ B)
    (hE : ∀ o, MeasurableSet (E₀ o)) (hF : ∀ o, MeasurableSet (E₃ o)) :
    occupiedMass ν n ℓ p₀ e₀ d B P₁ P₂ (fun o => E₀ o ∪ E₃ o) ≤
    occupiedMass ν n ℓ p₀ e₀ d B P₁ P₂ E₀ + occupiedMass ν n ℓ p₀ e₀ d B P₁ P₂ E₃ := by
  unfold occupiedMass
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun o _ => ?_
  have hi := (meshMass_integrable h₁ h₂ hd hB ℓ p₀ e₀ o).2
  rw [← integral_indicator ((hE o).union (hF o)),← integral_indicator (hE o),
    ← integral_indicator (hF o),← integral_add (hi.indicator (hE o)) (hi.indicator (hF o))]
  refine integral_mono (hi.indicator ((hE o).union (hF o)))
    ((hi.indicator (hE o)).add (hi.indicator (hF o))) ?_
  intro X
  have hh := (abs_nonneg _).trans (meshMass_bound hd hB ℓ p₀ e₀ P₁ P₂ o X).1
  by_cases he : X ∈ E₀ o <;> by_cases hf : X ∈ E₃ o <;>
    simp [he,hf,hh]

theorem MeshLoss.inter (h : MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ Q G₂)
    (h' : MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ D G₃)
    (h₁ : Measurable P₁) (h₂ : Measurable P₂) (hd : 0 ≤ d) (hB : 0 ≤ B) :
    MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ (Q+D) (fun o X => G₂ o X ∧ G₃ o X) := by
  obtain ⟨E,he,hc,hg⟩ := h
  obtain ⟨F,hf,hc',hg'⟩ := h'
  refine ⟨fun o => E o ∪ F o,fun o => (he o).union (hf o),
    (occupiedMass_union h₁ h₂ hd hB he hf).trans (add_le_add hc hc'),?_⟩
  intro o X hx hp
  exact ⟨hg o X (fun h => hx (.inl h)) hp,hg' o X (fun h => hx (.inr h)) hp⟩

end FPP3
