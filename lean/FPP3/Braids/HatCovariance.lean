module

public import FPP3.Braids.HatIntegration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The exact finite sum representation for the derivative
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}


noncomputable def hatMoment (ν : ProbabilityMeasure RationalField) (N j : ℕ)
    (ℓ : ℝ) (p e₀ : BraidSpace) (P₀ : RationalField → RationalTrajectory) :=
  ∫ X, freeMinimum X ℓ 0 * hatDot N j ℓ p e₀ (P₀ X) ∂(ν : Measure RationalField)

theorem Optimum.sum_hatMoment (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) :
    ∑ j ∈ Finset.range (N+1), hatMoment ν N j ℓ p e₀ P₀ =
      ∫ X, freeMinimum X ℓ 0 * initialSlope ℓ p e₀ P₀ X ∂(ν : Measure RationalField) := by
  have hi (j : ℕ) (_ : j ∈ Finset.range (N+1)) :
      Integrable (fun X => freeMinimum X ℓ 0 * hatDot N j ℓ p e₀ (P₀ X))
        (ν : Measure RationalField) :=
    (freeMinimum_memLp hν hℓ 0).integrable_mul (hw.hat_memLp hν hℓ he hN j)
  unfold hatMoment
  rw [← integral_finsetSum _ hi]
  apply integral_congr_ae
  filter_upwards with X
  rw [← Finset.mul_sum,sum_hatDot hN]
  rfl

theorem Optimum.derivative_sum (hw : Optimum ν ℓ (r • e₀) P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) :
    HasDerivAt (fun t : ℝ => freeCovariance ν ℓ (t • e₀))
      (-(∑ j ∈ Finset.range (N+1), hatMoment ν N j ℓ (r • e₀) e₀ P₀)) r := by
  rw [hw.sum_hatMoment hν hℓ he hN]
  exact hw.derivative hν hℓ he

theorem signed_mesh_gap (hν : InterpolatedLimit ν) (he : ‖e₀‖ = 1) :
    ∃ s t ε : ℝ, 0 < s ∧ s < t ∧ 0 < ε ∧ ∀ᶠ ℓ : ℝ in atTop,
      ∃ r ∈ Ioo s t, ∃ P₀, Optimum ν ℓ (r • e₀) P₀ ∧ ∀ N : ℕ, 0 < N →
        ε < ∑ j ∈ Finset.range (N+1), hatMoment ν N j ℓ (r • e₀) e₀ P₀ := by
  obtain ⟨s,t,ε,hs,hst,hε,hh⟩ := signed_derivative_gap hν he
  refine ⟨s,t,ε,hs,hst,hε,?_⟩
  filter_upwards [hh,eventually_ge_atTop (1:ℝ)] with ℓ hl hℓ
  obtain ⟨r,hr,P₀,hw,hd⟩ := hl
  refine ⟨r,hr,P₀,hw,fun N hN => ?_⟩
  rw [hw.sum_hatMoment hν hℓ he hN]
  exact hd

end FPP3
