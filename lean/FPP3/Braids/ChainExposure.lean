module

public import FPP3.Braids.TerminalSpacing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable covers for instability at the occupied sites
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


def chainExposure (ν : ProbabilityMeasure RationalField) (n : ℕ)
    (ℓ : ℝ) (p : BraidSpace) (B c : ℝ) (r₀ : ℕ → ℚ) (H₀ K₁ : ℕ → ℝ)
    (M₁ : ℕ → MarkCenter → Set RationalField) (S : Finset ℕ) (P : ℕ) (α R c₁ : ℝ)
    (r₁ : ℕ → ℚ) (H₁ K₂ : ℕ → ℝ) (S₁ : Finset ℕ) (A : Set RationalField)
    (o : MeshSite ν (1/5) n) :=
  A ∪ ⋃ j ∈ S₁, failedChain ν n ℓ p B c r₀ H₀ K₁ M₁ S P α R c₁ (r₁ j) (H₁ j) (K₂ j) o

theorem measurableSet_chainExposure (hs : SmallFailures ν S r₀ H₀ M₁ ξ)
    (hA : MeasurableSet A₀) (ℓ : ℝ) (p : BraidSpace) (B c : ℝ) (K₁ : ℕ → ℝ)
    (Pₐ : ℕ) (α R c₁ : ℝ) (r₁ : ℕ → ℚ) (H₁ K₂ : ℕ → ℝ)
    (S₁ : Finset ℕ) (o : MeshSite ν (1/5) n) :
    MeasurableSet (chainExposure ν n ℓ p B c r₀ H₀ K₁ M₁ S Pₐ α R c₁
      r₁ H₁ K₂ S₁ A₀ o) :=
  hA.union (MeasurableSet.iUnion fun _ => MeasurableSet.iUnion fun _ =>
    measurableSet_failedChain hs _ _ _ _ _ _ _ _ _ _ _ _ _)

theorem chainExposure_mem :
    X ∈ chainExposure ν n ℓ p₀ B c r₀ H₀ K₁ M₁ S Pₐ α R c₁ r₁ H₁ K₂ S₁ A₀ o₀ ↔
      X ∈ A₀ ∨ ∃ j ∈ S₁, X ∈ failedChain ν n ℓ p₀ B c r₀ H₀ K₁ M₁ S Pₐ α R c₁
        (r₁ j) (H₁ j) (K₂ j) o₀ := by
  simp only [chainExposure,mem_union,mem_iUnion,exists_prop]

def pairException (ν : ProbabilityMeasure RationalField) (A B : Set RationalField) :=
  toMeasurable (ν : Measure RationalField) (A ∪ B)

theorem pairException_prob
    (ha : (ν : Measure RationalField).real A ≤ (dyadicSize n)^16)
    (hb : (ν : Measure RationalField).real A' ≤ (dyadicSize n)^16) :
    (ν : Measure RationalField).real (pairException ν A A') ≤ 4*(dyadicSize n)^16 := by
  have he : (ν : Measure RationalField).real (pairException ν A A') =
      (ν : Measure RationalField).real (A ∪ A') :=
    congrArg ENNReal.toReal (measure_toMeasurable (μ:=(ν : Measure RationalField)) (A ∪ A'))
  rw [he]
  refine (measureReal_union_le _ _).trans ((add_le_add ha hb).trans ?_)
  linarith only [show 0 ≤ (dyadicSize n)^16 by positivity]

end FPP3
