module

public import FPP3.Braids.FiniteEntranceCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A countable catalogue covering each separated pair of compact sets
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {I I₁ I₂ : Finset ℕ}


def CoverPair (d₀ : ℝ) (I : Finset ℕ × Finset ℕ) : Prop :=
  ∀ x ∈ outerCover d₀ I.1, ∀ y ∈ outerCover d₀ I.2, 3*(d₀/10) < dist x y

theorem coverPair_exists (hd : 0 < d₀) (h₁ : IsCompact E₁) (h₂ : IsCompact E₂)
    (hs : ∀ x ∈ E₁, ∀ y ∈ E₂, d₀ ≤ dist x y) :
    ∃ I : Finset ℕ × Finset ℕ, CoverPair d₀ I ∧
      E₁ ⊆ innerCover d₀ I.1 ∧ E₂ ⊆ innerCover d₀ I.2 := by
  obtain ⟨I,hI,hi⟩ := finite_entrance_cover hd h₁
  obtain ⟨J,hJ,hj⟩ := finite_entrance_cover hd h₂
  refine ⟨(I,J),?_,hI,hJ⟩
  intro x hx y hy
  obtain ⟨p,hp,hpx⟩ := hi x hx
  obtain ⟨q,hq,hqy⟩ := hj y hy
  rw [dist_comm q y] at hqy
  linarith only [hs p hp q hq,hpx,hqy,dist_triangle p x q,dist_triangle x y q,hd]

theorem entrance_catalogue (d₀ : ℝ) :
    ∃ T : ℕ → Finset ℕ × Finset ℕ, (∀ i, CoverPair d₀ (T i)) ∧
      ∀ I, CoverPair d₀ I → ∃ i, T i = I := by
  have he : CoverPair d₀ (∅,∅) := by
    intro x hx
    simp [outerCover] at hx
  let : Nonempty {I | CoverPair d₀ I} := ⟨⟨_,he⟩⟩
  obtain ⟨T,hT⟩ := exists_surjective_nat {I | CoverPair d₀ I}
  refine ⟨fun i => (T i).val,fun i => (T i).property,?_⟩
  intro I hI
  obtain ⟨i,hi⟩ := hT ⟨I,hI⟩
  exact ⟨i,congrArg Subtype.val hi⟩

end FPP3
