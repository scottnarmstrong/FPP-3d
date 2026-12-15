module

public import FPP3.Braids.PathScalePrice
public import FPP3.Braids.ShortComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reading the same directed chord from either endpoint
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


noncomputable def arcDuration (a b : ℚ) : ℝ := |(b:ℝ)-a|

theorem arcDuration_nonneg (a b : ℚ) : 0 ≤ arcDuration a b := abs_nonneg _

theorem arcDuration_self (a : ℚ) : arcDuration a a = 0 := by
  simp [arcDuration]

theorem arcDuration_ordered (hab : a ≤ b) : arcDuration a b = (b:ℝ)-a :=
  abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast hab))

theorem arcDuration_comm (a b : ℚ) : arcDuration a b = arcDuration b a := abs_sub_comm _ _

theorem arcDuration_pos (hab : a ≠ b) : 0 < arcDuration a b := by
  exact abs_pos.mpr (sub_ne_zero.mpr (by exact_mod_cast hab.symm))

theorem arcDuration_triangle (a b s : ℚ) :
    arcDuration a b ≤ arcDuration a s + arcDuration s b :=
  (abs_sub_le (b:ℝ) s a).trans_eq (add_comm _ _)

noncomputable def arcCost (X : RationalField) (a b : ℚ) (x y : BraidSpace) : ℝ :=
  if a ≤ b then rationalCost X a b x y else rationalCost X b a y x

theorem arcCost_ordered (X : RationalField) (hab : a ≤ b) (x y : BraidSpace) :
    arcCost X a b x y = rationalCost X a b x y :=
  ite_eq_left hab

theorem arcCost_self (X : RationalField) (a : ℚ) (x y : BraidSpace) :
    arcCost X a a x y = 0 := by
  simp [arcCost,rationalCost]

theorem arcCost_comm (X : RationalField) (a b : ℚ) (x y : BraidSpace) :
    arcCost X a b x y = arcCost X b a y x := by
  rcases lt_trichotomy a b with h | rfl | h
  · rw [arcCost_ordered X h.le,arcCost,ite_eq_right (not_le.mpr h)]
  · rw [arcCost_self,arcCost_self]
  rw [arcCost_ordered X h.le,arcCost,ite_eq_right (not_le.mpr h)]

noncomputable def arcError (X : RationalField) (a b : ℚ) (x y : BraidSpace) :=
  arcCost X a b x y - kinetic (arcDuration a b) x y

theorem arcError_ordered (X : RationalField) (hab : a ≤ b) (x y : BraidSpace) :
    arcError X a b x y = rationalError X a b x y := by
  rw [arcError,arcCost_ordered X hab,arcDuration_ordered hab,rationalError]

theorem arcError_comm (X : RationalField) (a b : ℚ) (x y : BraidSpace) :
    arcError X a b x y = arcError X b a y x := by
  rw [arcError,arcError,arcCost_comm,arcDuration_comm,kinetic_comm]

end FPP3
