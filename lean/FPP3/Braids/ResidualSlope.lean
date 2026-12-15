module

public import FPP3.Braids.SlopeSummation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The uncapped residual along a hat
-/

@[expose] public section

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


noncomputable def residualSlope (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace) (R d₀ B : ℝ)
    (P₀ P₁ : RationalField → RationalTrajectory) (X : RationalField) : ℝ :=
  signedPathIntegral N j ℓ p e₀ P₀ P₁ X - gatedIntegral N j ℓ p e₀ R d₀ B X

theorem residual_sum (hw : Optimum ν ℓ 0 P₀) (hw' : Optimum ν ℓ p P₁)
    (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N)
    (hl : ℓ ≤ R) (hp : ‖p‖ ≤ R) (hC : 0 ≤ C)
    (h : ε < ∑ j ∈ Finset.range (N+1), hatMoment ν N j ℓ p e₀ P₁)
    (h₀ : |hatMoment ν N 0 ℓ p e₀ P₁| ≤ T)
    (hc : ∀ j ≤ N, 0 < j → ∀ᵐ c : ℝ,
      |∫ X, gatedWinner N j ℓ 0 p e₀ c R d₀ B X ∂(ν : Measure RationalField)| ≤ C) :
    2*ε - (2*T + (N:ℝ)*(C * (2*(R*R)))) <
      ∑ j ∈ Finset.range N, ∫ X, residualSlope N (j+1) ℓ p e₀ R d₀ B P₀ P₁ X
        ∂(ν : Measure RationalField) := by
  let v (j : ℕ) := ∫ X, gatedIntegral N j ℓ p e₀ R d₀ B X ∂(ν : Measure RationalField)
  have hR := (norm_nonneg p).trans hp
  have hv (j : ℕ) (hj : j ≤ N) (hj' : 0 < j) : |v j| ≤ C * (2*(R*R)) :=
    (gatedIntegral_mean hν hℓ hR he hN (hc j hj hj')).trans
      (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
        (mul_le_mul hl hp (norm_nonneg _) hR) (by norm_num)) hC)
  refine (slope_summation (fun j => hatMoment ν N j ℓ p e₀ P₁) v h h₀ hv).trans_eq (Finset.sum_congr rfl ?_)
  intro j hj
  have hj' : j+1 ≤ N := Finset.mem_range.mp hj
  unfold residualSlope
  rw [integral_sub (signedPath_integrable hw hw' hν hℓ he hN hj')
    (gatedIntegral_integrable hν hℓ hR he hN _ _ _ _),signedPath_mean hw hw' hν hℓ he hN hj']

end FPP3
