module

public import FPP3.Braids.NestedTerminal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A fine mark after a positive density of failed coarse radii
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


def failedChain (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ : ℝ) (p : BraidSpace)
    (B c : ℝ) (r₀ : ℕ → ℚ) (H₀ K₁ : ℕ → ℝ) (M₁ : ℕ → MarkCenter → Set RationalField)
    (S : Finset ℕ) (P : ℕ) (α R c₁ : ℝ) (r : ℚ) (H K : ℝ)
    (o : MeshSite ν (1/5) n) : Set RationalField :=
  largeChain (rowCenters ν n r₀) (rowMarks ν ℓ p B c r₀ H₀ K₁)
    (rowLinks ν ℓ p B c r₀ H₀ K₁ M₁) (FineMark ν n ℓ p R c₁ r H K)
    S P n α o

theorem coarse_failure_count (hf : FineNested ν n S r₀ H₀ r H)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hr : 0 < r) (hh : dyadicSize n ≤ (r:ℝ)) (hβ : β ≤ 1)
    (hr' : (r:ℝ) ≤ (dyadicSize n)^(1-β)) (hℓ : 1 ≤ ℓ)
    (hK₀ : 0 ≤ K₀) (hR : 0 ≤ R) (hc₁ : 0 < c₁)
    (h : MarkRows ν S r₀ H₀ K₁ M)
    (hB : 0 ≤ B) (hc : 0 < c) (hn : RowsNested ν n S r₀ H₀ Pₐ)
    (hs : SmallFailures ν S r₀ H₀ M₁ ξ) (hξ : 0 ≤ ξ)
    (hξ' : markingCost B/c*ξ ≤ Real.exp (-4/α)) (hP : 0 < Pₐ) (hα : 0 < α)
    (hS : ∀ i ∈ S, i ≤ n) (hn' : 0 < n) (hN : 2*(Pₐ:ℝ) ≤ α*n)
    (hdec : (Pₐ:ℝ) * Real.exp (1-(n:ℝ)/Pₐ) ≤ (dyadicSize n)^((1:ℝ)/(2*Pₐ))) (p : BraidSpace) :
    ∑ o : MeshSite ν (1/5) n, (ν : Measure RationalField).real
      (failedChain ν n ℓ p B c r₀ H₀ K₁ M₁ S Pₐ α R c₁ r H K₀ o) ≤
      fineBill K β n * (markingCost R/c₁) * (markingCost B/c) *
        (dyadicSize n)^((1:ℝ)/(2*Pₐ)) := by
  have ha := div_nonneg (markingCost_pos B).le hc.le
  have he := div_nonneg (markingCost_pos R).le hc₁.le
  exact largeChain_charge (h.roots hν hℓ hB hc n p) (h.edges hν hℓ hB hc hn hs p)
    (hf.terminal hν hg hK hr hh hβ hr' hℓ hK₀ hR hc₁ p)
    (mul_nonneg ha hξ) hξ' (mul_nonneg (fineBill_nonneg hK _ _) he)
    ha hP hα hS hn' hN hdec Finset.univ

end FPP3
