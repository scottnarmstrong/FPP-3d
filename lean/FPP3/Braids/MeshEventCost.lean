module

public import FPP3.Braids.MeshSignedSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Counting the fine centers that cover a weighted event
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


theorem mesh_event_cost (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hβ : β ≤ 1) (hr : ∀ j ∈ S, 0 < r₀ j)
    (hh : ∀ j ∈ S, dyadicSize n ≤ (r₀ j:ℝ))
    (hr' : ∀ j ∈ S, (r₀ j:ℝ) ≤ (dyadicSize n)^(1-β))
    (hw : Measurable P₀) (hw' : Measurable P₁) (hd : 0 ≤ d) (hB : 0 ≤ B)
    (hE : ∀ o, MeasurableSet (E₀' o))
    (hs : ∀ o, ∀ X ∈ E₀' o, 0 < meshMass ν n ℓ p e₀ d B P₀ P₁ o X →
      X ∈ D₁ ∨ ∃ j ∈ S, X ∈ Y₁ j (meshCenter ν (r₀ j) o))
    (ht : ∀ j ∈ S, ∀ G : Finset MarkCenter, ∑ y ∈ G, (ν : Measure RationalField).real (Y₁ j y) ≤ C) :
    ∑ o : MeshSite ν (1/5) n,
      ∫ X in E₀' o, meshMass ν n ℓ p e₀ d B P₀ P₁ o X ∂(ν : Measure RationalField) ≤
    massCeiling n d B * ((Fintype.card (MeshSite ν (1/5) n):ℝ) *
      (ν : Measure RationalField).real D₁ + (S.card:ℝ)*(fineBill K β n*C)) := by
  refine weighted_union_cost (J₂:=fun j o => Y₁ j (meshCenter ν (r₀ j) o))
    (fun o => (meshMass_integrable hw hw' hd hB ℓ p e₀ o).2)
    (massCeiling_nonneg hd hB n) (fun o X => (meshMass_bound hd hB ℓ p e₀ P₀ P₁ o X).2)
    hE hs ?_
  exact fun j hj => meshCenter_sum hν hg hK (hr _ hj) (hh _ hj) hβ (hr' _ hj) _ _ (ht _ hj)

end FPP3
