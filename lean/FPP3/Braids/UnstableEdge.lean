module

public import FPP3.Braids.AlarmSpacing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An unstable radius produces a joint mark at every sufficiently finer ready radius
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


theorem RowLowering.edge
    (hl : RowLowering ν n S r₀ H₀ ε ζ c L₀ X)
    (hν : MomentLimit ν) (hx : TypicalField X) (hL : 0 ≤ L₀)
    (hℓ : 1 ≤ ℓ) (hR : 1 ≤ R) (hΛ : 0 ≤ Λ)
    (h : MarkRows ν S r₀ H₀ K₁ M)
    (hsp : AlarmSpacing ν L₀ M Λ τ₁ τ₂ δ₁ δ₂ Pₐ)
    (ha : SmallFailures ν S r₀ H₀ (coarseAlarm ν ℓ p₀ R (K+3) τ₁ τ₂ δ₁ δ₂ r₀) ξ)
    (hi : i₀ ∈ S) (hj : j₀ ∈ S) (hij : i₀+Pₐ ≤ j₀)
    (hi' : ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ i₀ o₀ X)
    (hj' : ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ j₀ o₀ X)
    (hf : ¬BothStable ν X ℓ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ (r₀ i₀) (meshCenter ν (r₀ i₀) o₀)) :
    X ∈ rowLinks ν ℓ p₀ (markingRadius L₀ M) c r₀ H₀ (closeSlack ν θ r₀ H₀)
      (coarseAlarm ν ℓ p₀ R (K+3) τ₁ τ₂ δ₁ δ₂ r₀)
      i₀ (meshCenter ν (r₀ i₀) o₀) j₀ (meshCenter ν (r₀ j₀) o₀) := by
  refine hl.force hν hx hL hℓ hj hj' (ha _ hi _).1 ?_
  intro Y Z hr hm
  obtain ⟨hu,hu',_,_,hy,_⟩ := hi'
  obtain ⟨_,hr',hM,he,hy',_⟩ := hj'
  obtain ⟨h₁,h₂⟩ := (hsp h).2 i₀ hi j₀ hj hij
  have ht : meshSiteTime o₀ ∈ Icc (0:ℚ) 1 := hatTime_mem (by positivity) _
  by_contra hg
  exact hf ⟨h₁.stable hν hx hℓ hR hΛ hL ht hu hr hu' hr' hy hy' hM he hm
    (fun h => hg (.inl h)),h₂.stable hν hx hℓ hR hΛ hL ht hu hr hu' hr' hy hy' hM he hm
    (fun h => hg (.inr h))⟩

end FPP3
