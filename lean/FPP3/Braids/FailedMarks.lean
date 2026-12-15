module

public import FPP3.Braids.CoarseFailureMass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passage from deterministic successful changes to the chain event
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


theorem failedChain_mem
    (ho : X ∈ FineMark ν n ℓ p R c₁ r H K₀ o₀)
    (ht : S₁ ⊆ S) (hl : α*(n:ℝ) ≤ S₁.card)
    (hm : ∀ i ∈ S₁, X ∈ probableMark ν ℓ 0 p (K₁ i) B (r₀ i) (localWidth ν (r₀ i))
      (H₀ i) c (meshCenter ν (r₀ i) o₀))
    (he : ∀ i ∈ S₁, ∀ j ∈ S₁, i+Pₐ ≤ j →
      X ∈ probableJoint ν ℓ 0 p (K₁ j) B (r₀ j) (localWidth ν (r₀ j)) (H₀ j) c
        (M₁ i (meshCenter ν (r₀ i) o₀)) (meshCenter ν (r₀ j) o₀)) :
    X ∈ failedChain ν n ℓ p B c r₀ H₀ K₁ M₁ S Pₐ α R c₁ r H K₀ o₀ :=
  ⟨S₁,ht,hl,ho,hm,he⟩

theorem chain_threshold (B : ℝ) (hc : 0 < c) (α : ℝ) :
    ∃ ξ : ℝ, 0 < ξ ∧ markingCost B/c*ξ ≤ Real.exp (-4/α) :=
  ⟨_,div_pos (Real.exp_pos _) (div_pos (markingCost_pos B) hc),
    le_of_eq (mul_div_cancel₀ _ (div_pos (markingCost_pos B) hc).ne')⟩

theorem dense_failures (hα : 0 < α) (hS : K*(n:ℝ) ≤ S.card)
    (hready : (S.card:ℝ)/2 ≤ J.card) (hfail : α*(J.card:ℝ) ≤ S₁.card) :
    α*K/2 * (n:ℝ) ≤ S₁.card := by
  have hh := mul_le_mul_of_nonneg_left ((div_le_div_of_nonneg_right hS
    (by norm_num : (0:ℝ) ≤ 2)).trans hready) hα.le
  exact (le_of_eq (by ring)).trans (hh.trans hfail)

end FPP3
