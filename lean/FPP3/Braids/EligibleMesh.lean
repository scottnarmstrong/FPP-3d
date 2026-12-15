module

public import FPP3.Braids.RareMesh
public import FPP3.Braids.EligibleScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Density of usable incoming bands at all sites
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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {G : ℕ → RationalField → Prop} {U' : ℕ → Set RationalField} {F' : ℕ → RationalField → Prop}


def EligibleMesh (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ) (f : ℕ → ℚ)
    (N : ℕ) (L σ D₄ M H D δ η ε p₀ : ℝ) (X : RationalField) : Prop :=
  ∀ o : MeshSite ν (1/5) n, ManyTests S (1/100)
    (fun k Y => EligibleScale ν Y (f k) (meshSiteTime o) (meshSitePoint o) k N
      L σ D₄ M H D δ η ε p₀) X

theorem UniformEligibility.frequent (h : UniformEligibility L₀ σ N D₄ M H D δ η ε p₀ ξ)
    (hν : MomentLimit ν) (hr : CoarseRows ν n α β K S S')
    (hs : RareMesh ν n K γ (1/100) ξ) :
    (ν : Measure RationalField).real
      {X | ¬ EligibleMesh ν n S S' N L₀ σ D₄ M H D δ η ε p₀ X} ≤ (dyadicSize n)^γ := by
  refine hs S hr.1 (fun o k Y => EligibleScale ν Y (S' k) (meshSiteTime o)
    (meshSitePoint o) k N L₀ σ D₄ M H D δ η ε p₀) ?_
  intro o k hk
  obtain ⟨i,hi,he⟩ := hr.2.1 k hk
  exact h ν hν i hi (S' k) he k (hr.2.2 k hk).2.1 _ _

theorem SiteInput.eligible {H₀ : ℝ} {o : MeshSite ν (1/5) n}
    (h : SiteInput ν n S S' ℓ p₁ L₀ H₀ τ₁ τ₂ δ₁ δ₂ d B o X)
    (he : EligibleMesh ν n S S' N L₀ σ D₄ M H D δ η ε p₀ X) :
    let t := meshSiteTime o
    let z := meshSitePoint o
    ManyTests S (2/100) (fun k Y =>
      StableScale ν Y ℓ p₁ (S' k) t z L₀ H₀ τ₁ τ₂ δ₁ δ₂ ∧
      EligibleScale ν Y (S' k) t z k N L₀ σ D₄ M H D δ η ε p₀) X := by
  have hh : ManyTests S (1/100) (fun k Y =>
      StableScale ν Y ℓ p₁ (S' k) (meshSiteTime o) (meshSitePoint o)
        L₀ H₀ τ₁ τ₂ δ₁ δ₂) X := by
    rw [ManyTests,show (1:ℝ)-1/100=99/100 by norm_num]
    exact h.2.2.2
  rw [show (2:ℝ)/100=1/100+1/100 by norm_num]
  exact hh.inter (he o)

end FPP3
