module

public import FPP3.Braids.MotionConfidence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing between powers of the logarithm and dyadic coordinates
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem PowerBound.dyadic_le (h : PowerBound f) :
    ∀ᶠ n : ℕ in atTop, f n ≤ (2:ℝ)^n := by
  have ht := h.exp_small (Real.log_pos (by norm_num : (1:ℝ) < 2)) zero_lt_one
  filter_upwards [tendsto_natCast_atTop_atTop.eventually ht] with n hn
  rw [neg_mul,mul_comm (Real.log _) _,Real.exp_neg,Real.exp_nat_mul,Real.exp_log
    (by norm_num : (0:ℝ) < 2),← div_eq_mul_inv,div_le_one (by positivity)] at hn
  exact hn

theorem dyadic_power_bound (h : PowerBound f) :
    ∃ α : ℝ, 0 ≤ α ∧ ∀ᶠ n : ℕ in atTop, f n ≤ meshSteepness α (dyadicSize n) := by
  obtain ⟨β,hβ,hh⟩ := h
  have ht := Real.log_pos (by norm_num : (1:ℝ) < 2)
  have he := (tendsto_natCast_atTop_atTop (R:=ℝ)).eventually
    (eventually_ge_atTop ((Real.log 2)^2)⁻¹)
  refine ⟨2*β,by positivity,?_⟩
  filter_upwards [tendsto_natCast_atTop_atTop.eventually hh,he] with n hn hl
  have hc : 1 ≤ (n:ℝ)*(Real.log 2)^2 := (inv_le_iff_one_le_mul₀ (by positivity)).mp hl
  have hm : (n:ℝ) ≤ (meshLog (dyadicSize n))^2 := by
    rw [dyadic_meshLog]
    have hh : 0 ≤ (n:ℝ) := Nat.cast_nonneg n
    linarith only [mul_le_mul_of_nonneg_left hc hh,mul_nonneg hh ht.le]
  have hp := one_le_meshLog (dyadicSize_pos n) (dyadicSize_le n)
  rw [meshSteepness,Real.rpow_mul (zero_le_one.trans hp),Real.rpow_two]
  exact hn.2.trans (Real.rpow_le_rpow (Nat.cast_nonneg _) hm hβ)

end FPP3
