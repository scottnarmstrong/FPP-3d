module

public import FPP3.Braids.IncrementSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extracting the Gaussian factor from a lower curvature estimate
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}
variable {A D R T z : ℝ}

theorem jump_exponent (hR : 0 < R) (hQ : 0 < Q)
    (hd : s + Q*c*(z^2-4) ≤ D) (he : |T-D| ≤ A) :
    exp (R*(s-T)/Q) ≤ exp (4*(R*c)) * exp (-(R*c)*z^2) * exp (R*A/Q) := by
  have hh : s-T ≤ A-Q*c*(z^2-4) := by linarith only [hd,neg_abs_le (T-D),he]
  rw [← Real.exp_add,← Real.exp_add,Real.exp_le_exp]
  refine (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hh hR.le) hQ.le).trans_eq ?_
  field_simp
  ring

end FPP3
