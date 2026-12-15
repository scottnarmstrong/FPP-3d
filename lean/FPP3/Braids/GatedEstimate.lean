module

public import FPP3.Braids.GatedPairBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform replacement estimate in terms of short continuation failure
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


theorem gated_winner_estimate (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (hj' : 0 < j) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hR : 0 ≤ R)
    (p q : BraidSpace) (hd : 0 < d₀) (B : ℝ) (ht : 0 ≤ T) :
    ∀ᵐ c₀ : ℝ, T * |∫ X, gatedWinner N j ℓ p q e₀ c₀ R d₀ B X ∂(ν : Measure RationalField)| ≤
      9*T^2 * (ν : Measure RationalField).real
        {X | ¬DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀} +
      3 * (∫ X, (gatedBudget N ℓ p q R (unitBudget X))^2 ∂(ν : Measure RationalField)) := by
  filter_upwards [gated_transfer hν hN hj (zero_le_one.trans hℓ) p q e₀ R hd B] with c₀ hc
  have hm : Measurable (gatedWinner N j ℓ p q e₀ c₀ R d₀ B) :=
    gatedWinner_measurable measurable_id measurable_const N j ℓ p q e₀ R d₀ B
  have hu : Measurable (fun X => gatedBudget N ℓ p q R (unitBudget X)) :=
    (gatedBudget_measurable N ℓ p q R).comp unitBudget_measurable
  have hi := (gatedWinner_memLp hν hℓ hR he hN j p q c₀ d₀ B).integrable (by norm_num)
  have hk := (gatedPair_memLp hν hℓ hR he hN j p q c₀ d₀ B).integrable (by norm_num)
  have hh := (memLp_two_iff_integrable_sq hu.aestronglyMeasurable).mp
    (hν.gatedBudget_memLp (zero_le_one.trans hℓ) hR p q N)
  have hb : ∀ᵐ X ∂(ν : Measure RationalField), |gatedWinner N j ℓ p q e₀ c₀ R d₀ B X| ≤
      gatedBudget N ℓ p q R (unitBudget X) := by
    filter_upwards [hν.regular,hν.unit_budget] with X hx hx'
    exact gatedWinner_abs hx hx' (one_le_unitBudget X) hℓ hR he hN j p q c₀ d₀ B
  have ha := hc.estimate ht hm (gatedPair_measurable _ _ _ _ _ _ _ _ _ _) hu hi hk hh hb
    (gatedPair_budget hν hℓ hR he hN j p q c₀ d₀ B)
  rw [hatCopies,gatedPair_zero hν hN hj hj' hℓ he hR p q c₀ d₀ B,sub_zero] at ha
  exact ha

end FPP3
