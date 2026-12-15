module

public import FPP3.Braids.MarkExterior
public import FPP3.Braids.CenterCosts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nested cylinders for the rounding rule at two radii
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


theorem markCenter_time_inside (hr : 0 < r) (hr' : 0 < r') (ht : 2*r ≤ r')
    (W W' : ℝ) (t : ℚ) (z : BraidSpace) :
    markStart r' (markCenter r' W' t z) ≤ markStart r (markCenter r W t z) ∧
    markStop r (markCenter r W t z) ≤ markStop r' (markCenter r' W' t z) := by
  obtain ⟨hl,hu⟩ := markCenter_time hr W t z
  obtain ⟨hl',hu'⟩ := markCenter_time hr' W' t z
  exact ⟨max_le_max le_rfl (by linarith only [ht,hl',hu,hr]),
    min_le_min le_rfl (by linarith only [ht,hl,hu',hr])⟩

theorem markCenter_distance (hW : 0 < W) (hW' : 0 < W') (r r' t : ℚ) (z : BraidSpace) :
    dist (centerPosition W (markCenter r W t z)) (centerPosition W' (markCenter r' W' t z)) ≤
      W + W' := by
  exact (dist_triangle _ z _).trans (add_le_add
    (by rw [dist_comm]; exact markCenter_position hW r t z)
    (markCenter_position hW' r' t z))

theorem markCenter_inside (hr : 0 < r) (hr' : 0 < r') (ht : 2*r ≤ r')
    (hW : 0 < W) (hW' : 0 < W') (hs : H^3*W + (W + W') ≤ H'^3*W') (t : ℚ) (z : BraidSpace) :
    CylinderInside r W H (markCenter r W t z) r' W' H' (markCenter r' W' t z) := by
  have hh := markCenter_time_inside hr hr' ht W W' t z
  refine ⟨hh.1,hh.2,compl_subset_compl.mpr ?_⟩
  intro x hx
  rw [mem_ball] at hx ⊢
  exact (dist_triangle _ _ _).trans_lt ((add_lt_add_of_lt_of_le hx
    (markCenter_distance hW hW' r r' t z)).trans_le hs)

end FPP3
