module

public import FPP3.Braids.StationarySupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An L² estimate from one-sided tangency and a zero mean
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


theorem price_inner (hu : MemLp U 2 P) (hv : MemLp V 2 P) :
    (∫ ω, U ω * V ω ∂P) = ⟪hu.toLp U,hv.toLp V⟫ := by
  rw [L2.inner_def]
  refine integral_congr_ae ?_
  filter_upwards [hu.coeFn_toLp,hv.coeFn_toLp] with ω h₁ h₂
  rw [Real.inner_apply,h₁,h₂,mul_comm]

theorem price_cauchy (hu : MemLp U 2 P) (hv : MemLp V 2 P) :
    (∫ ω, U ω * V ω ∂P)^2 ≤ (∫ ω, U ω ^ 2 ∂P) * (∫ ω, V ω ^ 2 ∂P) := by
  simp only [sq,price_inner hu hv,price_inner hu hu,price_inner hv hv]
  rw [real_inner_self_eq_norm_sq,real_inner_self_eq_norm_sq,← mul_pow,← sq,← sq_abs]
  exact pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm _ _) 2

theorem point_remainder_sq (hK : 0 ≤ K) (h : C ≤ K/2) (ha : |C| ≤ B) :
    C^2 ≤ B * (K-C) := by
  have he : |C| ≤ K-C :=
    abs_le.mpr ⟨by linarith only [hK],
      by linarith⟩
  rw [← sq_abs,sq]
  exact mul_le_mul ha he (abs_nonneg _) ((abs_nonneg _).trans ha)

theorem mean_remainder_sq [IsProbabilityMeasure P] (hu : MemLp U 2 P)
    (hz : (∫ ω, U ω ∂P) = 0) (hK : 0 ≤ K)
    (ht : ∀ᵐ ω ∂P, U ω ≤ K/2) (hb : ∀ᵐ ω ∂P, |U ω| ≤ B) :
    (∫ ω, U ω^2 ∂P) ≤ B*K := by
  have hi := hu.integrable (by norm_num)
  have he : ∀ᵐ ω ∂P, U ω^2 ≤ B*(K-U ω) := by
    filter_upwards [ht,hb] with ω hh ha
    exact point_remainder_sq hK hh ha
  have hh := integral_mono_ae hu.integrable_sq
    (((integrable_const K).sub hi).const_mul B) he
  change _ ≤ ∫ ω, B*(K-U ω) ∂P at hh
  rwa [integral_const_mul,integral_sub (integrable_const _) hi,hz,sub_zero,
    integral_const,probReal_univ,one_smul] at hh

end FPP3
