module

public import FPP3.Braids.AbundantStability
public import FPP3.Braids.FailedMarks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charge of unstable sites to actual joint marks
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


theorem ActiveRows.chain
    (h : ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X)
    (hν : MomentLimit ν) (hL : 0 ≤ L₀) (hℓ : 1 ≤ ℓ) (hR : 1 ≤ R) (hΛ : 0 ≤ Λ)
    (hδ : 0 ≤ δ) (hS : δ₀*(n:ℝ) ≤ S.card)
    (hm : MarkRows ν S r₀ H₀ K₁ M)
    (hsp : AlarmSpacing ν L₀ M Λ τ₁ τ₂ δ₁ δ₂ Pₐ)
    (ha : SmallFailures ν S r₀ H₀ (coarseAlarm ν ℓ p₀ R (K+3) τ₁ τ₂ δ₁ δ₂ r₀) ξ)
    (hp : 0 < meshMass ν n ℓ p₀ e₀ d B P₁ P₂ o₀ X)
    (hf : ¬StableRadii ν n S r₀ H₀ ε ζ θ L₀ M ℓ δ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ o₀ X)
    (ht : X ∈ FineMark ν n ℓ p₀ D c₁ r H V o₀) :
    X ∈ failedChain ν n ℓ p₀ (markingRadius L₀ M) c r₀ H₀ (closeSlack ν θ r₀ H₀)
      (coarseAlarm ν ℓ p₀ R (K+3) τ₁ τ₂ δ₁ δ₂ r₀) S Pₐ (δ*δ₀) D c₁ r H V o₀ := by
  obtain ⟨J,hJ,hj,he⟩ := (h.2.2 _ hp).unstable hδ hS hf
  refine failedChain_mem ht hJ hj (fun i hi => (he i hi).2.1) ?_
  intro i hi j hj hij
  exact h.2.1.edge hν h.1 hL hℓ hR hΛ hm hsp ha (hJ hi) (hJ hj) hij
    (he i hi).1 (he j hj).1 (he i hi).2.2

end FPP3
