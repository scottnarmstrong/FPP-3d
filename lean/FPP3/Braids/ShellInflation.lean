module

public import FPP3.Braids.ShellMultiplicity
public import FPP3.Braids.DyadicBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An explicit envelope absorbing shell weights and the renewal threshold
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}


noncomputable def shellInflation (m : ℕ) : ℝ := ((2:ℝ)^m)^((1:ℝ)/100)

theorem shellInflation_one (m : ℕ) : 1 ≤ shellInflation m :=
  Real.one_le_rpow (one_le_pow₀ (by norm_num)) (by norm_num)

theorem shellInflation_linear (m : ℕ) :
    1 + (m:ℝ)*(Real.log 2/100) ≤ shellInflation m := by
  rw [shellInflation,Real.rpow_def_of_pos (by positivity),Real.log_pow]
  exact le_trans (by linarith : 1+(m:ℝ)*(Real.log 2/100) ≤ (m:ℝ)*Real.log 2*(1/100)+1)
    (Real.add_one_le_exp _)

theorem shell_inflation_budget (α : ℝ) (hC : 0 < C) :
    ∃ Z : ℝ, 1 ≤ Z ∧ ∀ j k : ℕ,
      C*(2:ℝ)^shellDistance j k * exp (-Z*shellInflation (shellDistance j k)) *
        shellWeight α j k ≤ dyadicSize (shellDistance j k) := by
  let c := Real.log 2/100
  have hc : 0 < c := div_pos (Real.log_pos (by norm_num : (1:ℝ)<2)) (by norm_num)
  let Z := max 1 (max (Real.log C+α) ((2*Real.log 2+2*α)/c))
  have hz : 1 ≤ Z := le_max_left _ _
  have h₀ : Real.log C+α ≤ Z := (le_max_left _ _).trans (le_max_right _ _)
  have h₁ : 2*Real.log 2 + 2*α ≤ Z*c := (div_le_iff₀ hc).mp
    ((le_max_right _ _).trans (le_max_right _ _))
  refine ⟨Z,hz,fun j k => ?_⟩
  let m := shellDistance j k
  have ht : C*(2:ℝ)^m * exp (-Z*shellInflation m) * exp (α*(2*(m:ℝ)+1)) ≤
      ((2:ℝ)^m)⁻¹ := by
    have hu : 1+(m:ℝ)*c ≤ shellInflation m := shellInflation_linear m
    have he := mul_le_mul_of_nonneg_left hu (zero_le_one.trans hz)
    have hh := mul_le_mul_of_nonneg_right h₁ (Nat.cast_nonneg m)
    have hp : exp ((m:ℝ)*Real.log 2) = (2:ℝ)^m := by
      rw [Real.exp_nat_mul,Real.exp_log (by norm_num)]
    rw [← hp,← Real.exp_neg]
    conv_lhs => lhs; lhs; lhs; rw [← Real.exp_log hC]
    rw [← Real.exp_add,← Real.exp_add,← Real.exp_add,Real.exp_le_exp]
    linarith only [h₀,he,hh]
  exact ht

end FPP3
