module

public import FPP3.Braids.InitialBudgetGrowth
public import FPP3.Braids.GatedBudgetGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From power-small excursion failures to power-small replacement errors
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


theorem hat_error_power (hN : 1 ≤ (N:ℝ)) (m : ℕ) {v A B K : ℝ}
    (ha : A ≤ 1 / (N:ℝ)^(2*m+6)) (hb : B ≤ (N:ℝ)^6*K)
    (he : (N:ℝ)^(m+6)*|v| ≤ 9*((N:ℝ)^(m+6))^2*A + 3*B) :
    |v| ≤ (9+3*K)/(N:ℝ)^m := by
  have hn := zero_lt_one.trans_le hN
  have hh := he
  have hc := mul_le_mul_of_nonneg_left ha (by positivity : 0 ≤ 9*((N:ℝ)^(m+6))^2)
  have hd : 9*((N:ℝ)^(m+6))^2 * (1 / (N:ℝ)^(2*m+6)) = 9*(N:ℝ)^6 := by
    rw [pow_add,pow_add _ (2*m),show (N:ℝ)^(2*m) = ((N:ℝ)^m)^2 by rw [Nat.mul_comm,pow_mul],mul_one_div]
    field_simp
  rw [hd] at hc
  rw [le_div_iff₀ (by positivity)]
  apply le_of_mul_le_mul_left _ (by positivity : 0 < (N:ℝ)^6)
  rw [pow_add] at hh hc
  linarith only [hh,hc,hb]

end FPP3
