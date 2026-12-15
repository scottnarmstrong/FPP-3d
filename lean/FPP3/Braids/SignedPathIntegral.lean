module

public import FPP3.Braids.HatExterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A pathwise signed integral with explicit handling of ties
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
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}
variable {P₁ : RationalField → RationalTrajectory}


theorem strictHat_integrable (hw : Optimum ν ℓ 0 P₀) (hw' : Optimum ν ℓ p P₁)
    (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hj : j ≤ N)
    (M : ℝ) :
    Integrable (Function.uncurry (strictHat N j ℓ p e₀ P₀ P₁))
      ((volume.restrict (Icc (-M) M)).prod (ν : Measure RationalField)) := by
  have hh := hw.tangent hν hℓ he hN hj
  have hh' := hw'.tangent hν hℓ he hN hj
  exact strictLag_integrable hh.2.1 hh'.2.1 hh.2.2.1 hh'.2.2.1
    hh.2.2.2.2.1 hh'.2.2.2.2.1 _

noncomputable def signedPathIntegral (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace)
    (P₀ P₁ : RationalField → RationalTrajectory) (X : RationalField) : ℝ :=
  ∫ c in Icc (-(ℓ*‖p‖)) (ℓ*‖p‖), strictHat N j ℓ p e₀ P₀ P₁ c X

theorem signedPath_integrable (hw : Optimum ν ℓ 0 P₀) (hw' : Optimum ν ℓ p P₁)
    (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hj : j ≤ N) :
    Integrable (signedPathIntegral N j ℓ p e₀ P₀ P₁) (ν : Measure RationalField) :=
  (strictHat_integrable hw hw' hν hℓ he hN hj _).integral_prod_right

theorem signedPath_mean (hw : Optimum ν ℓ 0 P₀) (hw' : Optimum ν ℓ p P₁)
    (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hj : j ≤ N) :
    (∫ X, signedPathIntegral N j ℓ p e₀ P₀ P₁ X ∂(ν : Measure RationalField)) =
      2 * hatMoment ν N j ℓ p e₀ P₁ :=
  (integral_integral_swap (strictHat_integrable hw hw' hν hℓ he hN hj _)).symm.trans
    (strict_hat_integral hw hw' hν hℓ he hN hj)

end FPP3
