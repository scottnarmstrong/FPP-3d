module

public import FPP3.Braids.InitialHatBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The coupled mixed moment and its common bounds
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


theorem Optimum.mixed_integrable (hw : Optimum ν ℓ q P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (j : ℕ) (p : BraidSpace) :
    Integrable (fun z => freeMinimum z.1 ℓ p * hatDot N j ℓ q e₀ (P₀ z.2)) (hatCopies ν N j) :=
  ((freeMinimum_memLp hν hℓ p).comp_measurePreserving
    (sharedLaw_first (ν : Measure RationalField) (hatExterior_measurable N j))).integrable_mul
      ((hw.hat_memLp hν hℓ he hN j).comp_measurePreserving
        (sharedLaw_second (ν : Measure RationalField) (hatExterior_measurable N j)))

theorem Optimum.mixed_abs (hw : Optimum ν ℓ q P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (j : ℕ) (hp : ‖p‖ ≤ R) (hq : ‖q‖ ≤ R) :
    ∀ᵐ z ∂hatCopies ν N j, |freeMinimum z.1 ℓ p * hatDot N j ℓ q e₀ (P₀ z.2)| ≤
      initialHatBudget N ℓ R (unitBudget z.2) + initialHatBudget N ℓ R (unitBudget z.1) := by
  have h₁ := sharedLaw_first (ν : Measure RationalField) (hatExterior_measurable N j)
  have h₂ := sharedLaw_second (ν : Measure RationalField) (hatExterior_measurable N j)
  filter_upwards [h₁.quasiMeasurePreserving.ae hν.unit_budget,
    h₂.quasiMeasurePreserving.ae ((hν.regular.and hν.unit_budget).and hw.2)] with z hx hy
  exact priced_hat_budget hx hy.1.1.1 hy.1.2 (one_le_unitBudget _) hℓ he hN hp hq hy.2 j

theorem Optimum.moment_abs (hw : Optimum ν ℓ q P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (j : ℕ) (hp : ‖p‖ ≤ R) (hq : ‖q‖ ≤ R) :
    ∀ᵐ X ∂(ν : Measure RationalField), |freeMinimum X ℓ p * hatDot N j ℓ q e₀ (P₀ X)| ≤
      initialHatBudget N ℓ R (unitBudget X) := by
  filter_upwards [hν.regular,hν.unit_budget,hw.2] with X hx hy hz
  exact priced_hat_abs hy hx.1 hy (one_le_unitBudget _) hℓ he hN hp hq hz j

end FPP3
