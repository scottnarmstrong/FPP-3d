module

public import FPP3.Braids.TangentCovariance
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Differentiating a stationary covariance by a weighted tangent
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


theorem squared_remainder_derivative (f : ℝ → ℝ) (x y C : ℝ)
    (h : ∀ s : ℝ, (f (x+s) - f x + s*y)^2 ≤ C*|s| * s^2) :
    HasDerivAt f (-y) x := by
  rw [hasDerivAt_iff_tendsto_slope_zero]
  refine Metric.tendsto_nhds.mpr fun ε hε => ?_
  have he : Tendsto (fun s : ℝ => C*|s|) (𝓝[≠] 0) (𝓝 0) := by
    have hc : Continuous (fun s : ℝ => C*|s|) := continuous_const.mul continuous_abs
    have hh : Tendsto (fun s : ℝ => C*|s|) (𝓝[≠] 0) (𝓝 (C*|0|)) :=
      (hc.tendsto 0).mono_left nhdsWithin_le_nhds
    rwa [abs_zero,mul_zero] at hh
  filter_upwards [he.eventually (gt_mem_nhds (sq_pos_of_pos hε)),self_mem_nhdsWithin]
    with s hs h₀
  have hn : s ≠ 0 := h₀
  have ha := (h s).trans_lt (mul_lt_mul_of_pos_right hs (sq_pos_of_ne_zero hn))
  rw [Real.dist_eq,smul_eq_mul,sub_neg_eq_add,show
    s⁻¹*(f (x+s)-f x) + y = (f (x+s)-f x+s*y)/s by field_simp]
  apply (sq_lt_sq₀ (abs_nonneg _) hε.le).mp
  rwa [sq_abs,div_pow,div_lt_iff₀ (sq_pos_of_ne_zero hn)]

end FPP3
