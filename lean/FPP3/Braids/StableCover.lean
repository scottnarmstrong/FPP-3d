module

public import FPP3.Braids.PassingRows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The mass lost to the two coarse tests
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


theorem PreparedRows.stable_cover
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ M₄ M S r₀ H₀)
    (h' : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₁' δ₃ δ₄ ε ζ θ c₁ L₁ M₀ M₃ S₁ r₁ H₁)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C) (hC : 1 ≤ C)
    (hη : η ≤ 1) (hb : b₀ ≤ 1) (hb' : b₁' ≤ 1) (hP : 0 < Pₐ)
    (hs : TerminalSpacing ν n η b₀ M₃)
    (hc : CoarseCharge ν n Pₐ (δ*δ₀) C (markingCost (markingRadius L₁ M₃)/c₁)
      (markingCost (markingRadius L₀ M)/c) η)
    (hα : 0 < δ*δ₀) (hξ : 0 ≤ ξ)
    (hξ' : markingCost (markingRadius L₀ M)/c*ξ ≤ Real.exp (-4/(δ*δ₀)))
    (hδ : 0 ≤ δ) (hδ' : δ₃ ≤ 1) (hR : 1 ≤ R) (hΛ : 0 ≤ Λ)
    (hsp : AlarmSpacing ν L₀ M Λ τ₁ τ₂ δ₁ δ₂ Pₐ)
    (hr : RecordedRows ν S r₀) (hD : 3*R < M₄^3)
    (ht₁ : CoarseTolerance R (K+3) τ₁ δ₁ ξ) (ht₂ : CoarseTolerance R (K+3) τ₂ δ₂ ξ)
    (h₁ : Optimum ν ℓ 0 P₁) (h₂ : Optimum ν ℓ p₀ P₂)
    (hp : s₀ ≤ ‖p₀‖) (hp' : ‖p₀‖ ≤ t₀) :
    ∃ E : MeshSite ν (1/5) n → Set RationalField, (∀ o, MeasurableSet (E o)) ∧
    occupiedMass ν n ℓ p₀ e₀ d B P₁ P₂ E ≤ massCeiling n d B *
      (chainFactor C (markingCost (markingRadius L₁ M₃)/c₁) (markingCost (markingRadius L₀ M)/c) *
      (n:ℝ) * (dyadicSize n)^((1:ℝ)/(2*Pₐ)-((51:ℝ)/20)*η)) ∧
    ∀ o X, X ∉ E o → 0 < meshMass ν n ℓ p₀ e₀ d B P₁ P₂ o X →
      TypicalField X ∧ StableRadii ν n S r₀ H₀ ε ζ θ L₀ M ℓ δ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ o X := by
  let A := {X | ¬ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X}
  let A' := {X | ¬ActiveRows ν n S₁ r₁ H₁ ε ζ θ c₁ L₁ M₃ ℓ δ₃ p₀ e₀ d B P₁ P₂ X}
  let A₀ := pairException ν A A'
  have hA : MeasurableSet A₀ := measurableSet_toMeasurable _ _
  have hA' : (ν : Measure RationalField).real A₀ ≤ 4*(dyadicSize n)^16 :=
    pairException_prob (h.active hp hp' h₁ h₂) (h'.active hp hp' h₁ h₂)
  let E := chainExposure ν n ℓ p₀ (markingRadius L₀ M) c r₀ H₀ (closeSlack ν θ r₀ H₀)
      (coarseAlarm ν ℓ p₀ R (K+3) τ₁ τ₂ δ₁ δ₂ r₀) S Pₐ (δ*δ₀)
      (markingRadius L₁ M₃) c₁ r₁ H₁ (closeSlack ν θ r₁ H₁) S₁ A₀
  have hf := h.alarms hr hν hD ht₁ ht₂ p₀
  refine ⟨E,measurableSet_chainExposure hf hA _ _ _ _ _ _ _ _ _ _ _ _ _,
    h.exposed_cost h' hν hg hC hη hb hb' hP hs hc hα hξ hξ' ((hsp (h.markRows hν)).1 n)
      hf h₁ h₂ hA hA',?_⟩
  intro o X he hu
  have hn : X ∉ A ∪ A' := fun hh => he (.inl (subset_toMeasurable _ _ hh))
  have ha : ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X :=
    not_not.mp fun hf => hn (.inl hf)
  exact ⟨ha.1,h.passing h' hν hδ hδ' hR hΛ hsp hf ha
    (not_not.mp fun hf => hn (.inr hf)) hu he⟩

end FPP3
