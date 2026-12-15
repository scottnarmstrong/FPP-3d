module

public import FPP3.Braids.CoarseFailureCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weighted cost of many conditional failures with preliminary exceptions
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {H' W' : ℝ} {r' : ℚ} {D₁ A₁ : Set RationalField}
variable {E₁ E₂ : Set BraidSpace}
variable {ι κ : Type*} {y₂ : MarkCenter} {K₀ : ℝ} {ν₀ : Measure Ω}
variable {μ : Measure Ω} [IsProbabilityMeasure μ] {f : Ω → ℝ} {D₀ : Set Ω}
variable {g₀ : ι → Ω → ℝ} {A₀ : ι → Set Ω} {J₂ : κ → ι → Set Ω} {S₀ : Finset κ}
variable {P₀ P₁ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
variable {o₀ : MeshSite ν (1/5) n}
variable {E₀' : MeshSite ν (1/5) n → Set RationalField}
variable {r₀ : ℕ → ℚ} {W₀ H₀ K₁ : ℕ → ℝ} {Y₁ : ℕ → MarkCenter → Set RationalField}
variable {Pₐ : ℕ} {a₃ b₃ : ℚ} {ν' : ProbabilityMeasure RationalField}
variable {r₁ : ℕ → ℚ} {W₁ H₁ K₂ : ℕ → ℝ} {M₁ : ℕ → MarkCenter → Set RationalField}
variable {J₁' : Finset (MeshSite ν (1/5) n)} {R₁ c₁ c₂ τ₀ : ℝ} {S₁ : Finset ℕ}


theorem coarse_failure_mass (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hβ : β ≤ 1) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R) (hc₁ : 0 < c₁)
    (hf : ∀ j ∈ S₁, FineNested ν n S r₀ H₀ (r₁ j) (H₁ j))
    (hr : ∀ j ∈ S₁, 0 < r₁ j) (hh : ∀ j ∈ S₁, dyadicSize n ≤ (r₁ j:ℝ))
    (hr' : ∀ j ∈ S₁, (r₁ j:ℝ) ≤ (dyadicSize n)^(1-β)) (hK₂ : ∀ j ∈ S₁, 0 ≤ K₂ j)
    (h : MarkRows ν S r₀ H₀ K₁ M)
    (hB : 0 ≤ B) (hc : 0 < c) (hn : RowsNested ν n S r₀ H₀ Pₐ)
    (hs : SmallFailures ν S r₀ H₀ M₁ ξ) (hξ : 0 ≤ ξ)
    (hξ' : markingCost B/c*ξ ≤ Real.exp (-4/α)) (hP : 0 < Pₐ) (hα : 0 < α)
    (hS : ∀ i ∈ S, i ≤ n) (hn' : 0 < n) (hN : 2*(Pₐ:ℝ) ≤ α*n)
    (hdec : (Pₐ:ℝ) * Real.exp (1-(n:ℝ)/Pₐ) ≤ (dyadicSize n)^((1:ℝ)/(2*Pₐ)))
    (hw : Measurable P₀) (hw' : Measurable P₁) (hd : 0 ≤ d) (hT : 0 ≤ T)
    (hE : ∀ o, MeasurableSet (E₀' o))
    (he : ∀ o, ∀ X ∈ E₀' o, 0 < meshMass ν n ℓ p e₀ d T P₀ P₁ o X →
      X ∈ D₁ ∨ ∃ j ∈ S₁, X ∈ failedChain ν n ℓ p B c r₀ H₀ K₁ M₁ S Pₐ α R c₁
        (r₁ j) (H₁ j) (K₂ j) o) :
    ∑ o : MeshSite ν (1/5) n,
      ∫ X in E₀' o, meshMass ν n ℓ p e₀ d T P₀ P₁ o X ∂(ν : Measure RationalField) ≤
    massCeiling n d T * ((Fintype.card (MeshSite ν (1/5) n):ℝ) *
      (ν : Measure RationalField).real D₁ + (S₁.card:ℝ) *
        (fineBill K β n * (markingCost R/c₁) * (markingCost B/c) *
          (dyadicSize n)^((1:ℝ)/(2*Pₐ)))) := by
  refine weighted_union_cost
    (J₂:=fun j => failedChain ν n ℓ p B c r₀ H₀ K₁ M₁ S Pₐ α R c₁ (r₁ j) (H₁ j) (K₂ j))
    (fun o => (meshMass_integrable hw hw' hd hT ℓ p e₀ o).2)
    (massCeiling_nonneg hd hT n)
    (fun o X => (meshMass_bound hd hT ℓ p e₀ P₀ P₁ o X).2)
    hE he ?_
  intro j hj
  exact coarse_failure_count (hf _ hj) hν hg hK (hr _ hj) (hh _ hj) hβ (hr' _ hj) hℓ
    (hK₂ _ hj) hR hc₁ h hB hc hn hs hξ hξ' hP hα hS hn' hN hdec p

end FPP3
