module

public import FPP3.Braids.ComparisonCap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional cancellation for the signed restricted optimizer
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
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


noncomputable def gatedPair (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (c₀ R d₀ B : ℝ) :
    RationalField × RationalField → ℝ :=
  signedWinner
    {X | (familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀).Nonempty}
    {X | (familyGate X ℓ q p (hatTime N (j-1)) (-c₀) R d₀).Nonempty}
    (fun X => familyMinimum X ℓ p q (hatTime N (j-1)) c₀ R d₀)
    (fun X => familyMinimum X ℓ q p (hatTime N (j-1)) (-c₀) R d₀ + c₀)
    (fun X => comparisonCap X ℓ p q (hatTime N (j-1)) (hatTime N (j+1)) c₀ R + B)
    (familySlope 1 N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀)
    (familySlope 1 N j ℓ q p e₀ (hatTime N (j-1)) (-c₀) R d₀)

noncomputable def gatedWinner (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (c₀ R d₀ B : ℝ)
    (X : RationalField) : ℝ := gatedPair N j ℓ p q e₀ c₀ R d₀ B (X,X)

theorem gatedPair_measurable (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (c₀ R d₀ B : ℝ) :
    Measurable (gatedPair N j ℓ p q e₀ c₀ R d₀ B) := by
  have hm : Measurable (id : RationalField → RationalField) := measurable_id
  exact signedWinner_measurable
    (familyGate_nonempty_measurable hm measurable_const ℓ p q _ R d₀)
    (familyGate_nonempty_measurable hm measurable_const ℓ q p _ R d₀)
    (familyMinimum_measurable hm measurable_const ℓ p q _ R d₀)
    ((familyMinimum_measurable hm measurable_const ℓ q p _ R d₀).add measurable_const)
    ((comparisonCap_measurable hm measurable_const ℓ p q _ _ R).add measurable_const)
    (familySlope_measurable hm measurable_const 1 N j ℓ p q e₀ _ R d₀)
    (familySlope_measurable hm measurable_const 1 N j ℓ q p e₀ _ R d₀)

theorem hatExterior_shift (N j : ℕ) (e₀ : BraidSpace) :
    Measurable[shiftInfo (HatRelation N j e₀)] (hatExterior N j) :=
  (hatExterior_observed N j).mono (hatExterior_shiftInfo N j e₀) le_rfl

theorem gatedPair_zero (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (hj' : 0 < j) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hR : 0 ≤ R)
    (p q : BraidSpace) (c₀ d₀ B : ℝ) :
    (∫ z, gatedPair N j ℓ p q e₀ c₀ R d₀ B z
      ∂sharedLaw (ν : Measure RationalField) (hatExterior_measurable N j)) = 0 := by
  have ha := family_tangent hν hN hj hj' hℓ he hR p q c₀ d₀ (abs_one (α:=ℝ))
  have hb := (family_tangent hν hN hj hj' hℓ he hR q p (-c₀) d₀ (abs_one (α:=ℝ))).lag c₀
  have hl := hatExterior_shiftInfo N j e₀
  exact signedWinner_zero ha hb (coupled_hats hν hN hj e₀) (hatExterior_measurable N j)
    (hatExterior_shift N j e₀) (hl _ (familyGate_exterior N j ℓ p q c₀ R d₀))
    (hl _ (familyGate_exterior N j ℓ q p (-c₀) R d₀))
    (((comparisonCap_exterior N j ℓ p q c₀ R).add measurable_const).mono hl le_rfl)

end FPP3
