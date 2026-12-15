module

public import FPP3.Braids.MatchedDefect
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Direct and exchanged transfer of a signed site and its mass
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
variable {p' q' : BraidSpace} {S' : Set BraidSpace} {w₁ w₂ : RationalTrajectory}


theorem PriceMatch.transfer (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hq : PriceMatch X Y ℓ q q' (hatTime N (j-1)) (20*B) D)
    (hw : WinnerPair X N j ℓ p q R d₀ B w w')
    (hz : WinnerPair Y N j ℓ p' q' R d₀ B w₁ w₂)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (e₀ : BraidSpace) (r : ℝ) (k : BraidLabel) :
    siteIntegral N j ℓ p' q' e₀ R d₀ B r w₁ w₂ Y k =
      siteIntegral N j ℓ p q e₀ R d₀ B r w w' X k ∧
    siteMass N j ℓ p' q' e₀ R d₀ B r w₁ w₂ Y k =
      siteMass N j ℓ p q e₀ R d₀ B r w w' X k := by
  have hl := hp.assigned hq hw hz hB hℓ hN hj hj' e₀ r k
  have hr := hq.assigned hp hw.swap hz.swap hB hℓ hN hj hj' e₀ r k
  exact ⟨congrArg₂ (· - ·) hl.1 hr.1,congrArg₂ (· + ·) hl.2 hr.2⟩

theorem PriceMatch.exchange (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hq : PriceMatch X Y ℓ q q' (hatTime N (j-1)) (20*B) D)
    (hw : WinnerPair X N j ℓ p q R d₀ B w w')
    (hz : WinnerPair Y N j ℓ p' q' R d₀ B w₁ w₂)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (e₀ : BraidSpace) (r : ℝ) (k : BraidLabel) :
    siteIntegral N j ℓ q' p' e₀ R d₀ B r w₂ w₁ Y k =
      -siteIntegral N j ℓ p q e₀ R d₀ B r w w' X k ∧
    siteMass N j ℓ q' p' e₀ R d₀ B r w₂ w₁ Y k =
      siteMass N j ℓ p q e₀ R d₀ B r w w' X k := by
  have ht := hp.transfer hq hw hz hB hℓ hN hj hj' e₀ r k
  rw [←ht.1,←ht.2]
  exact ⟨(neg_sub _ _).symm,add_comm _ _⟩

end FPP3
