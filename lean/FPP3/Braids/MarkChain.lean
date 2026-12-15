module

public import FPP3.Braids.LargeChain
public import FPP3.Braids.IndexDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The chain on deterministic coarse radii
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


def MarkRows (ν : ProbabilityMeasure RationalField) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ K₁ : ℕ → ℝ) (M : ℝ) : Prop :=
  ∀ j ∈ S, 0 < r₀ j ∧ (r₀ j:ℝ) ∈ Ioc (dyadicSize (j+1)) (dyadicSize j) ∧
    0 < localWidth ν (r₀ j) ∧ H₀ j ∈ Icc 2 M ∧ 0 ≤ K₁ j

@[instance_reducible]
noncomputable def rowExterior (ν : ProbabilityMeasure RationalField) (r₀ : ℕ → ℚ)
    (H₀ : ℕ → ℝ) (j : ℕ) (y : MarkCenter) : MeasurableSpace RationalField :=
  markExterior (r₀ j) (localWidth ν (r₀ j)) (H₀ j) y

noncomputable def rowCenters (ν : ProbabilityMeasure RationalField) (n : ℕ)
    (r₀ : ℕ → ℚ) (j : ℕ) (o : MeshSite ν (1/5) n) :=
  meshCenter ν (r₀ j) o

def rowMarks (ν : ProbabilityMeasure RationalField) (ℓ : ℝ) (p : BraidSpace) (B c : ℝ)
    (r₀ : ℕ → ℚ) (H₀ K₁ : ℕ → ℝ) (j : ℕ) (y : MarkCenter) : Set RationalField :=
  probableMark ν ℓ 0 p (K₁ j) B (r₀ j) (localWidth ν (r₀ j)) (H₀ j) c y

def rowLinks (ν : ProbabilityMeasure RationalField) (ℓ : ℝ) (p : BraidSpace) (B c : ℝ)
    (r₀ : ℕ → ℚ) (H₀ K₁ : ℕ → ℝ) (M₁ : ℕ → MarkCenter → Set RationalField)
    (i : ℕ) (y : MarkCenter) (j : ℕ) (z : MarkCenter) : Set RationalField :=
  probableJoint ν ℓ 0 p (K₁ j) B (r₀ j) (localWidth ν (r₀ j)) (H₀ j) c (M₁ i y) z

def FineMark (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ : ℝ) (p : BraidSpace)
    (B c : ℝ) (r : ℚ) (H K : ℝ) (o : MeshSite ν (1/5) n) : Set RationalField :=
  probableMark ν ℓ 0 p K B r (localWidth ν r) H c (meshCenter ν r o)

def SmallFailures (ν : ProbabilityMeasure RationalField) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (M₁ : ℕ → MarkCenter → Set RationalField) (ξ : ℝ) : Prop :=
  ∀ i ∈ S, ∀ y, MeasurableSet (M₁ i y) ∧
    ∀ D, MeasurableSet[rowExterior ν r₀ H₀ i y] D →
      (ν : Measure RationalField).real (D ∩ M₁ i y) ≤ ξ * (ν : Measure RationalField).real D

theorem MarkRows.roots (h : MarkRows ν S r₀ H₀ K₁ M)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hB : 0 ≤ B) (hc : 0 < c) (n : ℕ) (p : BraidSpace) :
    ChainRoot (ν : Measure RationalField) (rowExterior ν r₀ H₀) (rowCenters ν n r₀)
      (rowMarks ν ℓ p B c r₀ H₀ K₁) S (markingCost B/c) := by
  intro i hi
  obtain ⟨hr,_,hw,_,hk⟩ := h i hi
  exact ⟨fun _ => measurableSet_probableMark _ _ _ _ _ _ _ _ _ _ _,
    fun _ => probableMark_total hν hℓ hk hB hr hw hc _ _ _ _⟩

end FPP3
