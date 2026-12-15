module

public import FPP3.Braids.SpacedTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneously nested rows and two valid stability transfers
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


def AlarmSpacing (ν : ProbabilityMeasure RationalField) (L M Λ τ₁ τ₂ δ₁ δ₂ : ℝ)
    (P : ℕ) :=
  ∀ {S r₀ H₀ K₁}, MarkRows ν S r₀ H₀ K₁ M →
    (∀ n : ℕ, RowsNested ν n S r₀ H₀ P) ∧
    ∀ i ∈ S, ∀ j ∈ S, i+P ≤ j →
      TestSpacing ν L M Λ τ₁ δ₁ (r₀ i) (r₀ j) ∧ TestSpacing ν L M Λ τ₂ δ₂ (r₀ i) (r₀ j)

theorem alarm_spacing (hν : MomentLimit ν) (hM : 1 ≤ M)
    (L Λ : ℝ) (h₁ : CoarseTolerance R (K+3) τ₁ δ₁ ξ)
    (h₂ : CoarseTolerance R (K+3) τ₂ δ₂ ξ) :
    ∃ P : ℕ, 0 < P ∧ AlarmSpacing ν L M Λ τ₁ τ₂ δ₁ δ₂ P := by
  obtain ⟨η,hη,hh⟩ := test_spacing hν hM L Λ h₁.1 h₁.2.1
  obtain ⟨η',hη',hh'⟩ := test_spacing hν hM L Λ h₂.1 h₂.2.1
  obtain ⟨P,hP,hp⟩ := index_distance (lt_min hη hη')
  obtain ⟨N,_,hn⟩ := rows_nested hν hM
  refine ⟨P+N,by omega,?_⟩
  intro S r₀ H₀ K₁ hr
  constructor
  · intro n i hi j hj hij o
    exact hn hr n i hi j hj (by omega) o
  intro i hi j hj hij
  obtain ⟨ha,hb,_⟩ := hr i hi
  obtain ⟨hc,hd,_⟩ := hr j hj
  have he := hp (show i + P ≤ j by omega) hb.1 hd.2
  have hf := hb.2.trans (dyadicSize_le i)
  have hg := (dyadicSize_pos _).trans hb.1
  exact ⟨hh ha hc hf (he.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) hg.le)),
    hh' ha hc hf (he.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) hg.le))⟩

end FPP3
