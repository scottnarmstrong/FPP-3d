module

public import FPP3.Braids.IncrementSum
public import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Logarithmic costs of a chain with as many steps as its physical step size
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
variable {n : ℝ}

theorem pressure_log_bounds (hs : 2 < s) (hl : s ≤ n) (hu : n ≤ s+1) :
    1 ≤ n*s ∧ 1 ≤ log (2+n*s) ∧ log (2+n*s)^2 ≤ 4 * log (2+s)^2 := by
  have hp : 1 ≤ n*s := by nlinarith
  have h₁ : 1 ≤ log (2+n*s) :=
    (Real.le_log_iff_exp_le (by linarith)).mpr (by linarith [Real.exp_one_lt_three])
  have h₂ : log (2+n*s) ≤ 2 * log (2+s) := by
    have hh := log_le_log (by linarith : 0 < 2+n*s)
      (by nlinarith : 2+n*s ≤ (2+s)^2)
    simpa only [Real.log_pow,Nat.cast_ofNat] using hh
  refine ⟨hp,h₁,?_⟩
  have he := pow_le_pow_left₀ (zero_le_one.trans h₁) h₂ 2
  linarith only [he]

theorem pressure_sqrt_bound (hs : 2 < s) (hl : s ≤ n) (hu : n ≤ s+1) :
    √(n*s * log (2+n*s)) ≤ n * log (2+n*s)^2 := by
  obtain ⟨_,h₁,_⟩ := pressure_log_bounds hs hl hu
  have hn : 0 ≤ n := by linarith
  have ht := zero_le_one.trans h₁
  refine (Real.sqrt_le_iff).mpr ⟨by positivity,?_⟩
  exact le_trans (mul_le_mul (by nlinarith : n*s ≤ n^2)
    (show log (2+n*s) ≤ (log (2+n*s)^2)^2 by
      have hu' := pow_le_pow_left₀ ht (by nlinarith : log (2+n*s) ≤ log (2+n*s)^2) 2
      exact le_trans (by nlinarith only [h₁]) hu')
    ht (sq_nonneg _)) (by rw [mul_pow])

end FPP3
