module

public import FPP3.Braids.MarkChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The exterior at a larger cylinder is available at each subsequent site
-/

@[expose] public section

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


def RowsNested (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (P : ℕ) :=
  ∀ i ∈ S, ∀ j ∈ S, i+P ≤ j → ∀ o : MeshSite ν (1/5) n,
    rowExterior ν r₀ H₀ i (rowCenters ν n r₀ i o) ≤ rowExterior ν r₀ H₀ j (rowCenters ν n r₀ j o)

def FineNested (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (r : ℚ) (H : ℝ) :=
  ∀ i ∈ S, ∀ o : MeshSite ν (1/5) n,
    rowExterior ν r₀ H₀ i (rowCenters ν n r₀ i o) ≤
      markExterior r (localWidth ν r) H (meshCenter ν r o)

theorem rows_nested (hν : MomentLimit ν) (hM : 1 ≤ M) :
    ∃ P : ℕ, 0 < P ∧ ∀ {S r₀ H₀ K₁}, MarkRows ν S r₀ H₀ K₁ M →
      ∀ n : ℕ, RowsNested ν n S r₀ H₀ P := by
  obtain ⟨δ,hδ,_,hs⟩ := separated_cylinders hν hM zero_lt_one
  obtain ⟨P,hP,hp⟩ := index_distance hδ
  refine ⟨P,hP,?_⟩
  intro S r₀ H₀ K₁ h n i hi j hj hij o
  obtain ⟨hr,ht,_,hh,_⟩ := h i hi
  obtain ⟨hr',ht',_,hh',_⟩ := h j hj
  have he := hp hij ht.1 ht'.2
  exact ((hs hr' hr (ht.2.trans (dyadicSize_le i)) he
    (by linarith only [hh'.1]) hh'.2 hh.1).2.2 (meshSiteTime o) (meshSitePoint o)).exterior

theorem fine_nested (hν : MomentLimit ν) (hM : 1 ≤ M) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ {S r₀ H₀ K₁ M₀}, MarkRows ν S r₀ H₀ K₁ M₀ →
    ∀ {r : ℚ} {H : ℝ}, 0 < r → 0 ≤ H → H ≤ M → (∀ i ∈ S, (r:ℝ) ≤ δ*r₀ i) →
      ∀ n : ℕ, FineNested ν n S r₀ H₀ r H := by
  obtain ⟨δ,hδ,_,hs⟩ := separated_cylinders hν hM zero_lt_one
  refine ⟨δ,hδ,?_⟩
  intro S r₀ H₀ K₁ M₀ h r H hr hH hH' hs' n i hi o
  obtain ⟨hr',ht,_,hh,_⟩ := h i hi
  exact ((hs hr hr' (ht.2.trans (dyadicSize_le i)) (hs' i hi) hH hH' hh.1).2.2
    (meshSiteTime o) (meshSitePoint o)).exterior

end FPP3
