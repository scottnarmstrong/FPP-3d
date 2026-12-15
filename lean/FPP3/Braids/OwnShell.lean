module

public import FPP3.Braids.ShellRegular
public import FPP3.Braids.BandEnds
public import FPP3.Braids.ExteriorFixed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An incoming shell test preserved outside the selected time band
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


def ownShell (ν : ProbabilityMeasure RationalField) (C Z : ℝ) (t : ℚ)
    (z : BraidSpace) (k : ℕ) :=
  (badShell ν (1/5) C Z t z true k k)ᶜ

theorem badShell_band (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (σ : Bool) (j k : ℕ) :
    MeasurableSet[bandInfo (shellStart t σ j) (shellStop t σ j)]
      (badShell ν ρ C Z t z σ j k) :=
  ⟨_,badShell_measurable _ _ _ _ _ _ _ _ _,badShell_preimage _ _ _ _ _ _ _ _ _⟩

theorem ownShell_band (ν : ProbabilityMeasure RationalField) (C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (k : ℕ) :
    MeasurableSet[bandInfo (shellStart t true k) (shellStop t true k)]
      (ownShell ν C Z t z k) :=
  (badShell_band _ _ _ _ _ _ _ _ _).compl

theorem ShellControl.increase (h : ShellControl X σ' ρ C u)
    (hρ : 0 < ρ) (hC : 0 ≤ C) (hu : u ≤ v) : ShellControl X σ' ρ C v := by
  intro m n s t hs hst ht hd x y hx hy
  have hh := zero_le_one.trans (dyadicSeries_one hρ)
  have he := dyadicSize_pos n
  refine (h m n s t hs hst ht hd x y hx hy).trans ?_
  unfold enlargedBudget dyadicBudget dyadicWeight
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left (by linarith only [hu]) (by positivity)) (by positivity)) (by positivity)

theorem ownShell_all (h : X ∈ ownShell ν C Z t z k) (hC : 0 ≤ C) (hZ : 0 ≤ Z) (j : ℕ) :
    X ∉ badShell ν (1/5) C Z t z true k j := by
  have h₁ : ShellControl (centeredShell ν (1/5) t z k X) true (1/5) C
      (Z*shellInflation (shellDistance k k)) := not_not.mp h
  have hh : shellInflation (shellDistance k k) = 1 := by simp [shellDistance,shellInflation]
  exact not_not.mpr (h₁.increase (by norm_num) hC
    (mul_le_mul_of_nonneg_left (hh.trans_le (shellInflation_one _)) hZ))

theorem other_shell_disjoint (t : ℚ) (h : σ' ≠ true ∨ j₀ ≠ k) :
    Disjoint (Ioo (shellStart t true k:ℝ) (shellStop t true k:ℝ))
      (Ioo (shellStart t σ' j₀:ℝ) (shellStop t σ' j₀:ℝ)) := by
  cases σ'
  · refine band_disjoint (Or.inr ?_)
    rw [(shellInterval_bounds t k).2.1,(shellInterval_bounds t j₀).2.2.1]
    linarith only [dyadicRat_pos (k+1),dyadicRat_pos (j₀+1)]
  rcases (h.resolve_left (by simp)).lt_or_gt with he|he
  · exact (shellInterval_disjoint t true he).symm
  exact shellInterval_disjoint t true he

end FPP3
