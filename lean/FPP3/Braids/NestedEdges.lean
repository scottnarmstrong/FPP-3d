module

public import FPP3.Braids.NestedRows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The joint mark and failure estimate gives the edge cost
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


theorem rowExterior_le (ν : ProbabilityMeasure RationalField) (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ)
    (j : ℕ) (y : MarkCenter) :
    rowExterior ν r₀ H₀ j y ≤ inferInstanceAs (MeasurableSpace RationalField) :=
  markExterior_le _ _ _ _

theorem MarkRows.edges (h : MarkRows ν S r₀ H₀ K₁ M)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hB : 0 ≤ B) (hc : 0 < c)
    (hn : RowsNested ν n S r₀ H₀ Pₐ) (hf : SmallFailures ν S r₀ H₀ M₁ ξ)
    (p : BraidSpace) :
    ChainEdge (ν : Measure RationalField) (rowExterior ν r₀ H₀) (rowCenters ν n r₀)
      (rowLinks ν ℓ p B c r₀ H₀ K₁ M₁) S Pₐ (markingCost B/c*ξ) := by
  intro i hi j hj hij
  obtain ⟨hr,_,hw,_,hk⟩ := h j hj
  refine ⟨fun o => ⟨hn _ hi _ hj hij o,measurableSet_probableJoint _ _ _ _ _ _ _ _ _ _
    (hf i hi _).1 _⟩,?_⟩
  intro y G hG E hE
  let : DecidableEq MarkCenter := fun a b => Classical.propDecidable (a=b)
  have he : MeasurableSet E := rowExterior_le _ _ _ _ _ _ hE
  have he' : ∀ z ∈ G.image (rowCenters ν n r₀ j), MeasurableSet[rowExterior ν r₀ H₀ j z] E :=
    fun z hz => by
      obtain ⟨o,ho,rfl⟩ := Finset.mem_image.mp hz
      have hm := hn i hi j hj hij o
      rw [hG o ho] at hm
      exact hm _ hE
  rw [mul_assoc (markingCost B/c) ξ]
  refine le_trans (probableJoint_count hν hℓ hk hB hr hw hc 0 p (hf _ hi y).1 he he') ?_
  exact mul_le_mul_of_nonneg_left ((hf _ hi _).2 E hE) (div_nonneg (markingCost_pos _).le hc.le)

end FPP3
