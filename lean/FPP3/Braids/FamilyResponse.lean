module

public import FPP3.Braids.GateSymmetry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Restricted response of a single competing family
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


noncomputable def familyResponse (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (c₀ R d₀ B : ℝ)
    (X : RationalField) : ℝ :=
  let a := hatTime N (j-1)
  let b := hatTime N (j+1)
  leadWeight (familyGate X ℓ p q a c₀ R d₀).Nonempty
    (familyGate X ℓ q p a (-c₀) R d₀).Nonempty
    (familyMinimum X ℓ p q a c₀ R d₀) (familyMinimum X ℓ q p a (-c₀) R d₀ + c₀)
    (comparisonCap X ℓ p q a b c₀ R + B) * familySlope 1 N j ℓ p q e₀ a c₀ R d₀ X

theorem leadWeight_reverse (a' b' : Prop) (u v c d B : ℝ) :
    leadWeight a' b' u (v + -d) (c + B) =
      leadWeight a' b' (u+d) v (c+d+B) := by
  rw [← leadWeight_shift a' b' u (v + -d) (c + B) d,add_assoc,neg_add_cancel,add_zero]
  congr 1
  ring

theorem gatedWinner_response (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R)
    (N j : ℕ) (p q e₀ : BraidSpace) (c₀ d₀ B : ℝ) :
    gatedWinner N j ℓ p q e₀ c₀ R d₀ B X =
      familyResponse N j ℓ q p e₀ (-c₀) R d₀ B X -
      familyResponse N j ℓ p q e₀ c₀ R d₀ B X := by
  simp only [familyResponse,neg_neg]
  rw [leadWeight_reverse,comparisonCap_reverse hX hℓ hR]
  rfl

theorem gatedWinner_reverse (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R)
    (N j : ℕ) (p q e₀ : BraidSpace) (c₀ d₀ B : ℝ) :
    gatedWinner N j ℓ q p e₀ (-c₀) R d₀ B X =
      -gatedWinner N j ℓ p q e₀ c₀ R d₀ B X := by
  rw [gatedWinner_response hX hℓ hR,gatedWinner_response hX hℓ hR,neg_neg,neg_sub]

end FPP3
