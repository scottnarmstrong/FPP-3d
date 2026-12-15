module

public import FPP3.Braids.ShellInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local time coordinates of dyadic shells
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


def shellRadius (r : ℚ) (j : ℕ) := dyadicRat j / r

theorem shellRadius_zero (r : ℚ) : shellRadius r 0 = 1/r := by
  simp [shellRadius,dyadicRat]

theorem shellRadius_pos (hr : 0 < r) (j : ℕ) : 0 < shellRadius r j :=
  div_pos (dyadicRat_pos j) hr

theorem shellRadius_half (r : ℚ) (j : ℕ) :
    shellRadius r (j+1) = shellRadius r j / 2 := by
  rw [shellRadius,shellRadius,dyadicRat_half]
  ring

theorem shellRadius_cast (r : ℚ) (j : ℕ) :
    (shellRadius r j : ℝ) = dyadicSize j / (r:ℝ) := by
  rw [shellRadius,Rat.cast_div,dyadicRat_cast]

theorem shellRadius_cast_pos (hr : 0 < r) (j : ℕ) : 0 < (shellRadius r j : ℝ) := by
  exact_mod_cast shellRadius_pos hr j

theorem shellRadius_duration (r : ℚ) (j : ℕ) (a b : ℚ) :
    ((b / shellRadius r j:ℚ):ℝ) - ((a / shellRadius r j:ℚ):ℝ) =
      ((b:ℝ) - a) / (dyadicSize j / (r:ℝ)) := by
  rw [Rat.cast_div,Rat.cast_div,shellRadius_cast,sub_div]

def OnShell (r : ℚ) (j : ℕ) (σ : Bool) (a b : ℚ) :=
  shellRadius r j * shellLeft σ ≤ a ∧ a < b ∧ b ≤ shellRadius r j * shellRight σ

theorem OnShell.normalize (h : OnShell r j σ a b) (hr : 0 < r) :
    shellLeft σ ≤ a / shellRadius r j ∧ a / shellRadius r j < b / shellRadius r j ∧
      b / shellRadius r j ≤ shellRight σ := by
  have ht := shellRadius_pos hr j
  exact ⟨(le_div_iff₀ ht).mpr (by rw [mul_comm];exact h.1),
    (div_lt_div_iff_of_pos_right ht).mpr h.2.1,
    (div_le_iff₀ ht).mpr (by rw [mul_comm];exact h.2.2)⟩

theorem OnShell.duration (h : OnShell r j σ a b) (hr : 0 < r) :
    (b:ℝ)-a ≤ dyadicSize j / (r:ℝ) := by
  have ht := shellRadius_pos hr j
  have he : shellRight σ ≤ shellLeft σ + 1 := by cases σ <;> norm_num [shellRight,shellLeft]
  have hh : b-a ≤ shellRadius r j := by
    linarith only [mul_le_mul_of_nonneg_left he ht.le,h.1,h.2.2]
  rw [← shellRadius_cast]
  exact_mod_cast hh

end FPP3
