module

public import Mathlib.Probability.Moments.Variance
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import IsotropicVariance.Paper.Closing.VarianceSentence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# From a passage-time exponential moment to an upper exponent

The center need not be the mean. Constants are absorbed by the same
deterministic threshold for every random variable and center.
-/

public section

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem sqrt_variance_le_of_exp_moment {X : Ω → ℝ} (hX : AEMeasurable X P)
    {c s : ℝ} (hs : 0 < s) (h : (∫⁻ ω, ENNReal.ofReal (Real.exp (|X ω - c| / s)) ∂P) ≤ 2) :
    Real.sqrt (variance X P) ≤ Real.sqrt 2 * s := by
  have he := IsotropicVariance.Paper.Closing.evariance_le_of_lintegral_exp_le hX hs h
  have hb : variance X P ≤ 2 * s ^ 2 := ENNReal.toReal_le_of_le_ofReal (by positivity) he
  have hsq := Real.sqrt_le_sqrt hb
  rwa [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2), Real.sqrt_sq_eq_abs, abs_of_pos hs] at hsq

/-- Uniform in the observable and its centering. -/
theorem exists_power_threshold (P : Measure Ω) [IsProbabilityMeasure P] {α ε C : ℝ}
    (hε : 0 < ε) (hC : 0 < C) :
    ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n → ∀ X : Ω → ℝ, AEMeasurable X P → ∀ c : ℝ,
      (∫⁻ ω, ENNReal.ofReal (Real.exp (|X ω - c| / (C * n ^ (α - ε)))) ∂P) ≤ 2 →
        Real.sqrt (variance X P) ≤ n ^ (α - ε / 2) := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_rpow_atTop (half_pos hε)).eventually (eventually_ge_atTop (Real.sqrt 2 * C)))
  refine ⟨max 1 N, le_max_left _ _, ?_⟩
  intro n hn X hX c h
  have h₁ := (le_max_left _ _).trans hn
  have hn₀ := zero_lt_one.trans_le h₁
  have hpow := Real.rpow_pos_of_pos hn₀ (α - ε)
  calc
    _ ≤ Real.sqrt 2 * (C * n ^ (α - ε)) := sqrt_variance_le_of_exp_moment hX (mul_pos hC hpow) h
    _ = Real.sqrt 2 * C * n ^ (α - ε) := (mul_assoc _ _ _).symm
    _ ≤ n ^ (ε / 2) * n ^ (α - ε) :=
      mul_le_mul_of_nonneg_right (hN n ((le_max_right _ _).trans hn)) hpow.le
    _ = n ^ (α - ε / 2) := by rw [← Real.rpow_add hn₀]; congr 1; ring

/-- One exponent and one threshold for two estimates with distinct exponents. -/
theorem combine_power_bounds {E : Type*} {A : ℝ → E → ℝ} {S : Set E} {α a b L U : ℝ}
    (ha : 0 < a) (hb : 0 < b)
    (h₁ : ∀ n, L ≤ n → ∀ e ∈ S, n ^ a ≤ A n e)
    (h₂ : ∀ n, U ≤ n → ∀ e ∈ S, A n e ≤ n ^ (α - b)) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e ∈ S, n ^ ε ≤ A n e ∧ A n e ≤ n ^ (α - ε) := by
  refine ⟨min a b, lt_min ha hb, max 1 (max L U), le_max_left _ _, ?_⟩
  intro n hn e he
  have hN := (le_max_left _ _).trans hn
  have hLU := (le_max_right _ _).trans hn
  refine ⟨(Real.rpow_le_rpow_of_exponent_le hN (min_le_left _ _)).trans
    (h₁ n ((le_max_left _ _).trans hLU) e he), ?_⟩
  exact (h₂ n ((le_max_right _ _).trans hLU) e he).trans
    (Real.rpow_le_rpow_of_exponent_le hN (sub_le_sub_left (min_le_right _ _) _))

end FPP3
