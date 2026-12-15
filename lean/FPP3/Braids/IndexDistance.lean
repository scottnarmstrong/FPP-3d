module

public import FPP3.Braids.SeparatedCylinders
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Time ratios from a fixed separation of dyadic indices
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


theorem bin_ratio (hj : (j:ℕ) + (N+1) ≤ k) (hu : dyadicSize (j+1) < u)
    (hd : d ≤ dyadicSize k) :
    d ≤ dyadicSize N * u := by
  have hh : dyadicSize (j+(N+1)) = dyadicSize N * dyadicSize (j+1) := by
    rw [show j+(N+1) = N+(j+1) by omega]
    unfold dyadicSize
    rw [pow_add,mul_inv]
  refine hd.trans ((dyadicSize_antitone hj).trans ?_)
  rw [hh]
  exact mul_le_mul_of_nonneg_left hu.le (dyadicSize_pos N).le

theorem index_distance (hδ : 0 < δ) :
    ∃ P : ℕ, 0 < P ∧ ∀ {i j : ℕ} {u d : ℝ},
      i+P ≤ j → dyadicSize (i+1) < u → d ≤ dyadicSize j → d ≤ δ*u := by
  obtain ⟨N,hN⟩ := (dyadicSize_tendsto.eventually (gt_mem_nhds hδ)).exists
  refine ⟨N+1,Nat.succ_pos _,?_⟩
  intro i j u d h hu hd
  exact (bin_ratio h hu hd).trans
    (mul_le_mul_of_nonneg_right (le_of_lt hN) ((dyadicSize_pos _).trans hu).le)

theorem index_bound (hu : dyadicSize n ≤ u) (hh : u ≤ dyadicSize j) : j ≤ n := by
  by_contra! h
  have he := (hu.trans hh).trans (dyadicSize_antitone h)
  rw [dyadicSize_half] at he
  linarith only [dyadicSize_pos n,he]

end FPP3
