module

public import FPP3.Braids.OwnShell
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Shell regularity in a resampled pair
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
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}
variable {k' j₀ k₀ k₁ k₂ : ℕ} {σ' : Bool}


def InShell (t : ℚ) (k : ℕ) (a b : ℚ) :=
  shellStart t true k ≤ a ∧ b ≤ shellStop t true k

theorem InShell.disjoint (h : InShell t k a b) (he : σ' ≠ true ∨ j₀ ≠ k) :
    Disjoint (Ioo (a:ℝ) b) (Ioo (shellStart t σ' j₀:ℝ) (shellStop t σ' j₀:ℝ)) :=
  (other_shell_disjoint t he).mono_left (Ioo_subset_Ioo (by exact_mod_cast h.1)
    (by exact_mod_cast h.2))

theorem InShell.other (h : InShell t k a b) (he : SameTimeExterior (a:ℝ) b X Y)
    (hd : σ' ≠ true ∨ j₀ ≠ k) (ν : ProbabilityMeasure RationalField) (C Z : ℝ)
    (z : BraidSpace) (k₀ : ℕ) :
    X ∈ badShell ν (1/5) C Z t z σ' j₀ k₀ ↔ Y ∈ badShell ν (1/5) C Z t z σ' j₀ k₀ := by
  obtain ⟨A,_,ha⟩ := badShell_band ν (1/5) C Z t z σ' j₀ k₀
  rw [← ha,mem_preimage,mem_preimage,he.restriction (h.disjoint hd)]

theorem ShellRegular.replace (h : ShellRegular ν (1/5) C Z t z k₀ X)
    (ha : InShell t k a b) (he : SameTimeExterior (a:ℝ) b X Y)
    (hC : 0 ≤ C) (hZ : 0 ≤ Z) (hy : Y ∈ ownShell ν C Z t z k) :
    ShellRegular ν (1/5) C Z t z k₀ Y := by
  intro σ j
  by_cases hh : σ ≠ true ∨ j ≠ k
  · exact (ha.other he hh ν C Z z k₀).not.mp (h σ j)
  push Not at hh
  rw [hh.1,hh.2]
  exact ownShell_all hy hC hZ k₀

theorem InShell.regularity (ha : InShell t k a b) (he : SameTimeExterior (a:ℝ) b X Y)
    (hC : 0 ≤ C) (hZ : 0 ≤ Z) (hx : X ∈ ownShell ν C Z t z k)
    (hy : Y ∈ ownShell ν C Z t z k) (k₀ : ℕ) :
    ShellRegular ν (1/5) C Z t z k₀ X ↔ ShellRegular ν (1/5) C Z t z k₀ Y :=
  ⟨fun h => h.replace ha he hC hZ hy,fun h => h.replace ha he.symm hC hZ hx⟩

end FPP3
