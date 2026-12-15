module

public import FPP3.Braids.ChainExpectation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Factoring the exponential reward of a chain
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
variable {m : ℕ} {X : Setting m} {a b C n D R : ℝ}

theorem reward_factor (s Q R : ℝ) (d : Fin N → ℝ) :
    ENNReal.ofReal (exp (R * (N*s - ∑ i, d i) / Q)) =
      ∏ i : Fin N, ENNReal.ofReal (exp (R * (s - d i) / Q)) := by
  rw [← ENNReal.ofReal_prod_of_nonneg fun _ _ => (exp_pos _).le,← Real.exp_sum,
    ← Finset.sum_div,← Finset.mul_sum,Finset.sum_sub_distrib,
    Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]

end FPP3
