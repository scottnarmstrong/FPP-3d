module

public import FPP3.Braids.ExposureCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stable radii outside the measurable chain cover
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


theorem PreparedRows.alarms
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ M₄ M S r₀ H₀)
    (hr : RecordedRows ν S r₀) (hν : MomentLimit ν) (hR : 3*R < M₄^3)
    (h₁ : CoarseTolerance R (K+3) τ₁ δ₁ ξ) (h₂ : CoarseTolerance R (K+3) τ₂ δ₂ ξ)
    (p : BraidSpace) :
    SmallFailures ν S r₀ H₀ (coarseAlarm ν ℓ p R (K+3) τ₁ τ₂ δ₁ δ₂ r₀) ξ := by
  refine h₁.alarm h₂ hν hr ?_ ℓ p
  intro j hj
  obtain ⟨_,_,hh,_⟩ := h.2.2.2.2.2.2.1 j hj
  exact hR.trans_le (pow_le_pow_left₀ (by linarith only [h.1.1]) hh.1 _)

theorem PreparedRows.passing
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ M₄ M S r₀ H₀)
    (_h' : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₁' δ₃ δ₄ ε ζ θ c₁ L₁ M₀ M₃ S₁ r₁ H₁)
    (hν : MomentLimit ν)
    (hδ : 0 ≤ δ) (hδ' : δ₃ ≤ 1) (hR : 1 ≤ R) (hΛ : 0 ≤ Λ)
    (hsp : AlarmSpacing ν L₀ M Λ τ₁ τ₂ δ₁ δ₂ Pₐ)
    (hf : SmallFailures ν S r₀ H₀ (coarseAlarm ν ℓ p₀ R (K+3) τ₁ τ₂ δ₁ δ₂ r₀) ξ)
    (ha : ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X)
    (ha' : ActiveRows ν n S₁ r₁ H₁ ε ζ θ c₁ L₁ M₃ ℓ δ₃ p₀ e₀ d B P₁ P₂ X)
    (hp : 0 < meshMass ν n ℓ p₀ e₀ d B P₁ P₂ o₀ X)
    (he : X ∉ chainExposure ν n ℓ p₀ (markingRadius L₀ M) c r₀ H₀ (closeSlack ν θ r₀ H₀)
      (coarseAlarm ν ℓ p₀ R (K+3) τ₁ τ₂ δ₁ δ₂ r₀) S Pₐ (δ*δ₀)
      (markingRadius L₁ M₃) c₁ r₁ H₁ (closeSlack ν θ r₁ H₁) S₁ A₀ o₀) :
    StableRadii ν n S r₀ H₀ ε ζ θ L₀ M ℓ δ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ o₀ X := by
  obtain ⟨j,hj,_,ht⟩ := (ha'.2.2 o₀ hp).choose hδ'
  by_contra hn
  apply he
  refine chainExposure_mem.mpr (.inr ⟨j,hj,?_⟩)
  exact ha.chain hν h.2.1 h.2.2.1 hR hΛ hδ h.2.2.2.2.2.1 (h.markRows hν) hsp hf hp hn ht

end FPP3
