module

public import FPP3.Braids.TangentWeights
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional centering for the actual free minimizer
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
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}


theorem coupled_hats (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (e₀ : BraidSpace) : CoupledShifts (ν : Measure RationalField) (HatRelation N j e₀) :=
  hat_coupling hν.perturbation hN hj e₀

theorem Optimum.tangent (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hj : j ≤ N) :
    TangentBound (ν : Measure RationalField) (HatRelation N j e₀)
      (fun X => freeMinimum X ℓ p) (fun X => hatDot N j ℓ p e₀ (P₀ X))
      (hatCurvature N j ℓ e₀) := by
  refine ⟨hatCurvature_nonneg (zero_le_one.trans hℓ) _ _ _,freeMinimum_measurable ℓ p,
    (hatDot_continuous _ _ _ _ _).measurable.comp hw.1,
    (freeMinimum_memLp hν hℓ p).integrable (by norm_num),
    (hw.hat_memLp hν hℓ he hN j).integrable (by norm_num),
    fun X => RationalComposes X ∧ UnitEnvelope X (unitBudget X) ∧ FreeNear X ℓ p 0 (P₀ X),
    hν.1.1.and (hν.unit_budget.and hw.2),?_⟩
  intro X Y hx hy _ hh
  exact hh.freeMinimum hx.1 hy.1 hx.2.1 hy.2.1 hN hj hℓ he hx.2.2

theorem Optimum.conditional_zero (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hj : j ≤ N) :
    (ν : Measure RationalField)[(fun X => hatDot N j ℓ p e₀ (P₀ X)) |
      valueInfo (HatRelation N j e₀) (fun X => freeMinimum X ℓ p)] =ᵐ[(ν : Measure RationalField)] 0 :=
  (hw.tangent hν hℓ he hN hj).conditional_zero (coupled_hats hν hN hj e₀)

theorem Optimum.price_zero (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hj : j ≤ N) :
    (∫ X, freeMinimum X ℓ p * hatDot N j ℓ p e₀ (P₀ X) ∂(ν : Measure RationalField)) = 0 :=
  (hw.tangent hν hℓ he hN hj).price_mean (coupled_hats hν hN hj e₀)
    (freeMinimum_memLp hν hℓ p) (hw.hat_memLp hν hℓ he hN j)

end FPP3
