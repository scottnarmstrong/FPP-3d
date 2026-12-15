module

public import FPP3.Braids.QuadraticDerivative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The derivative of the covariance along each spatial ray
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}


theorem price_shift_residual (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1)
    (p : BraidSpace) (P₀ : RationalField → RationalTrajectory) (s : ℝ) :
    |freeMinimum X ℓ (p+s • e₀) - freeMinimum X ℓ p + s*initialSlope ℓ p e₀ P₀ X| ≤
      2*ℓ*|s| := by
  have hh := freeMinimum_lipschitz h hℓ (p+s • e₀) p
  rw [dist_eq_norm,add_sub_cancel_left,norm_smul,Real.norm_eq_abs,he,mul_one] at hh
  refine (abs_add_le _ _).trans ((add_le_add hh ?_).trans_eq
    (show ℓ*|s| + |s| * ℓ = 2*ℓ*|s| by ring))
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (initialSlope_abs (zero_le_one.trans hℓ) he _ _ _)
    (abs_nonneg _)

theorem Optimum.covariance_remainder (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (s : ℝ) :
    (freeCovariance ν ℓ (p+s • e₀) - freeCovariance ν ℓ p +
      s*(∫ X, freeMinimum X ℓ 0 * initialSlope ℓ p e₀ P₀ X ∂(ν : Measure RationalField)))^2 ≤
      (∫ X, freeMinimum X ℓ 0 ^ 2 ∂(ν : Measure RationalField)) *
        (2*ℓ*|s| * (ℓ*s^2)) := by
  refine price_covariance_remainder (freeMinimum_memLp hν hℓ 0) (freeMinimum_memLp hν hℓ p)
    (freeMinimum_memLp hν hℓ _) (hw.memLp_slope (zero_le_one.trans hℓ) he)
    (freeMinimum_mean hν _ _ _) (hw.slope_zero hν hℓ he) (by positivity) ?_ ?_
  · filter_upwards [hν.1.1,hν.unit_budget,hw.2] with X hX hu hx
    linarith only [freeMinimum_tangent (P₀ := P₀) hX hu hℓ he hx s]
  exact hν.unit_budget.mono fun _ h => price_shift_residual h hℓ he p P₀ s

theorem Optimum.derivative (hw : Optimum ν ℓ (r • e₀) P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) :
    HasDerivAt (fun t : ℝ => freeCovariance ν ℓ (t • e₀))
      (-(∫ X, freeMinimum X ℓ 0 * initialSlope ℓ (r • e₀) e₀ P₀ X
        ∂(ν : Measure RationalField))) r := by
  refine squared_remainder_derivative _ _ _
    ((∫ X, freeMinimum X ℓ 0 ^ 2 ∂(ν : Measure RationalField)) * (2*ℓ^2)) (fun s => ?_)
  rw [add_smul]
  exact (hw.covariance_remainder hν hℓ he s).trans_eq (by ring)

end FPP3
