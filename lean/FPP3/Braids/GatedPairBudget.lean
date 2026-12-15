module

public import FPP3.Braids.TransferEstimate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common square-integrable majorant in the two coupled problems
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


theorem gatedBudget_measurable (N : ℕ) (ℓ : ℝ) (p q : BraidSpace) (R : ℝ) :
    Measurable (gatedBudget N ℓ p q R) := by
  have hc : Continuous (gatedBudget N ℓ p q R) := by
    unfold gatedBudget gateRadius pricedRadius confinementRadius gateBudget
    fun_prop
  exact hc.measurable

theorem gatedBudget_nonneg (hK : 0 ≤ K) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R) (N : ℕ)
    (p q : BraidSpace) : 0 ≤ gatedBudget N ℓ p q R K := by
  have hp := gateRadius_nonneg hK hℓ p hR
  have hq := gateRadius_nonneg hK hℓ q hR
  unfold gatedBudget
  positivity

theorem familySlope_budget (hX : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R) (he : ‖e₀‖ = 1) (hN : 0 < N)
    (j : ℕ) (p q : BraidSpace) (c₀ d₀ : ℝ) :
    |familySlope 1 N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀ X| ≤ gatedBudget N ℓ p q R K := by
  have hh := gateRadius_nonneg (zero_le_one.trans hK) (zero_le_one.trans hℓ) q hR
  refine (familySlope_abs hX h hK hℓ (hatTime_mem hN _) hR he hN j p q c₀ d₀
    (abs_one (α:=ℝ))).trans ?_
  exact le_add_of_nonneg_left (by positivity)

theorem gatedPair_budget (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R)
    (he : ‖e₀‖ = 1) (hN : 0 < N) (j : ℕ) (p q : BraidSpace) (c₀ d₀ B : ℝ) :
    ∀ᵐ z ∂hatCopies ν N j, |gatedPair N j ℓ p q e₀ c₀ R d₀ B z| ≤
      gatedBudget N ℓ p q R (unitBudget z.2) + gatedBudget N ℓ p q R (unitBudget z.1) := by
  have hh := hν.regular.and hν.unit_budget
  have h₁ := sharedLaw_first (ν : Measure RationalField) (hatExterior_measurable N j)
  have h₂ := sharedLaw_second (ν : Measure RationalField) (hatExterior_measurable N j)
  filter_upwards [h₁.quasiMeasurePreserving.ae hh,h₂.quasiMeasurePreserving.ae hh] with z hx hy
  have hl := familySlope_budget hx.1 hx.2 (one_le_unitBudget _) hℓ hR he hN j p q c₀ d₀
  have hr := familySlope_budget hy.1 hy.2 (one_le_unitBudget _) hℓ hR he hN j q p (-c₀) d₀
  have heq : gatedBudget N ℓ q p R (unitBudget z.2) =
      gatedBudget N ℓ p q R (unitBudget z.2) := add_comm _ _
  exact (gatedPair_abs _ _ _ _ _ _ _ _ _ _ _).trans (add_le_add (hr.trans_eq heq) hl)

end FPP3
