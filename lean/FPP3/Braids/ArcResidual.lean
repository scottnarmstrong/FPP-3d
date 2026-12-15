module

public import FPP3.Braids.OrientedArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Converting excess kinetic costs into displacement residuals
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


theorem kinetic_midpoint_residual (hu : 0 < u) (x y z : BraidSpace) :
    (2*dist x y-dist x z)^2 ≤
      4*u*(kinetic u x y + kinetic u y z - kinetic (2*u) x z) := by
  have ha : |dist x y-dist x z| ≤ dist y z := by
    refine abs_le.mpr ⟨?_,?_⟩
    · linarith only [dist_triangle x y z]
    linarith only [dist_triangle x z y,dist_comm z y]
  have hb := pow_le_pow_left₀ (abs_nonneg _) ha 2
  rw [sq_abs] at hb
  have he : 4*u*(kinetic u x y + kinetic u y z - kinetic (2*u) x z) =
      2*dist x y^2+2*dist y z^2-dist x z^2 := by
    unfold kinetic
    field_simp
    ring
  rw [he]
  linarith only [hb]

theorem kinetic_endpoint_residual (hu : 0 < u) (x y : BraidSpace) :
    (2*dist x y)^2 = 8*u*kinetic u x y := by
  unfold kinetic
  field_simp
  ring

theorem arcError_negative (hu : 0 ≤ u) (h : u * |arcError X a b x y| ≤ E) :
    u * kinetic (arcDuration a b) x y ≤ u * arcCost X a b x y + E := by
  have hh := (mul_le_mul_of_nonneg_left (neg_le_abs (arcError X a b x y)) hu).trans h
  unfold arcError at hh
  linarith only [hh]

theorem arcError_positive (hu : 0 ≤ u) (h : u * |arcError X a b x y| ≤ E) :
    u * arcCost X a b x y ≤ u * kinetic (arcDuration a b) x y + E := by
  have hh := (mul_le_mul_of_nonneg_left (le_abs_self (arcError X a b x y)) hu).trans h
  unfold arcError at hh
  linarith only [hh]

theorem kinetic_duration_nonneg (a b : ℚ) (x y : BraidSpace) :
    0 ≤ kinetic (arcDuration a b) x y :=
  div_nonneg (sq_nonneg _) (mul_nonneg (by norm_num) (arcDuration_nonneg _ _))

end FPP3
