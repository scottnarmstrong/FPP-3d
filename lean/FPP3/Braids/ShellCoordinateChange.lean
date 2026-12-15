module

public import FPP3.Braids.LocalField
public import FPP3.Braids.ShellRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact identity for the correction under a change of shell units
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


theorem shell_to_record_time (hr : 0 < r) (j : ℕ) (a : ℚ) :
    dyadicRat j * (a / shellRadius r j) = r*a := by
  have hd := dyadicRat_pos j
  rw [shellRadius]
  field_simp

theorem shell_to_record_space (hν : MomentLimit ν) (j : ℕ) (u : ℝ) (x : BraidSpace) :
    localWidth ν (dyadicSize j) • ((localWidth ν u / localWidth ν (dyadicSize j)) • x) =
      localWidth ν u • x := by
  have hd := localWidth_pos hν (dyadicSize_pos j) (dyadicSize_le j)
  rw [smul_smul,mul_div_cancel₀ _ hd.ne']

theorem localField_shell_error (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (t : ℚ) (z : BraidSpace) (X : RationalField) (j : ℕ) (hab : a < b) (x y : BraidSpace) :
    rationalError (localField ν hr t z X) a b x y =
      localGauge ν (dyadicSize j) / localGauge ν r *
        rationalError (centeredShell ν ((1:ℝ)/5) t z j X)
          (a / shellRadius r j) (b / shellRadius r j)
          ((localWidth ν r / localWidth ν (dyadicSize j)) • x)
          ((localWidth ν r / localWidth ν (dyadicSize j)) • y) := by
  have hd := localGauge_pos hν (dyadicSize_pos j) (dyadicSize_le j)
  have he := (div_lt_div_iff_of_pos_right (shellRadius_pos hr j)).mpr hab
  rw [localField_error hν hr hr' _ _ _ hab,centeredShell_localField,
    localField_error hν (dyadicRat_pos j) ((dyadicRat_cast j).trans_le (dyadicSize_le j))
      _ _ _ he,dyadicRat_cast,shell_to_record_time hr,shell_to_record_time hr,
      shell_to_record_space hν,shell_to_record_space hν]
  rw [div_mul_eq_mul_div,mul_div_cancel₀ _ hd.ne']

end FPP3
