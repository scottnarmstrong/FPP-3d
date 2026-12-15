module

public import FPP3.Braids.InitialSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A stationary upper tangent has mean zero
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


theorem stationary_quadratic (hK : 0 ≤ K) (h : ∀ s : ℝ, 0 ≤ s*C + K*s^2/2) :
    C = 0 := by
  have hp : 0 < K + 1 := by positivity
  have he := h (-C/(K+1))
  field_simp at he
  by_contra hn
  nlinarith only [he,sq_pos_of_ne_zero hn,mul_nonneg hK (sq_nonneg C)]

theorem stationary_support [IsProbabilityMeasure P] (hK : 0 ≤ K) (hu : Integrable U P)
    (hd : Integrable D₀ P) (hy : ∀ s, Integrable (Y₀ s) P)
    (he : ∀ s, (∫ ω, Y₀ s ω ∂P) = ∫ ω, U ω ∂P)
    (ht : ∀ s : ℝ, ∀ᵐ ω ∂P, Y₀ s ω - U ω ≤ s*D₀ ω + K*s^2/2) :
    (∫ ω, D₀ ω ∂P) = 0 := by
  apply stationary_quadratic hK
  intro s
  have hh := integral_mono_ae ((hy s).sub hu)
    ((hd.const_mul s).add (integrable_const (K*s^2/2))) (ht s)
  change (∫ ω, Y₀ s ω - U ω ∂P) ≤ ∫ ω, s*D₀ ω + K*s^2/2 ∂P at hh
  rwa [integral_sub (hy s) hu,he s,sub_self,integral_add (hd.const_mul _) (integrable_const _),
    integral_const_mul,integral_const,probReal_univ,one_smul] at hh

theorem Optimum.slope_zero (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) :
    (∫ X, initialSlope ℓ p e₀ P₀ X ∂(ν : Measure RationalField)) = 0 := by
  have hl := zero_le_one.trans hℓ
  have hi (x : BraidSpace) := (freeMinimum_memLp hν hℓ x).integrable (by norm_num)
  refine stationary_support (Y₀ := fun s X => freeMinimum X ℓ (p+(-s) • e₀))
    hl (hi p) ((hw.memLp_slope hl he).integrable (by norm_num)) (fun _ => hi _)
    (fun _ => freeMinimum_mean hν _ _ _) ?_
  intro s
  filter_upwards [hν.1.1,hν.unit_budget,hw.2] with X hX hu hx
  simpa only [neg_neg,neg_sq] using
    (freeMinimum_tangent (P₀ := P₀) hX hu hℓ he hx (-s))

end FPP3
