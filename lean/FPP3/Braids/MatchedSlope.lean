module

public import FPP3.Braids.GateSuffix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Preservation of all eligible restricted slopes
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


theorem PriceMatch.slope (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hq : PriceMatch X Y ℓ q q' (hatTime N (j-1)) (20*B) D) (hB : 0 ≤ B)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B)
    (hX : RegularField X) (hY : RegularField Y) (hℓ : 0 ≤ ℓ)
    (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (hu : ControlledWindow X ℓ (hatTime N (j-1)) (hatTime N (j+1)) R d₀ B)
    (hu' : ControlledWindow Y ℓ (hatTime N (j-1)) (hatTime N (j+1)) R d₀ B)
    (hz : ‖p‖ ≤ R) (hz' : ‖p'‖ ≤ R)
    (ht : familyMinimum X ℓ p q (hatTime N (j-1)) c₀ R d₀ ≤ freeMinimum X ℓ p + 4*B)
    (hf : familyMinimum Y ℓ p' q' (hatTime N (j-1)) (c₀+C-D) R d₀ =
      familyMinimum X ℓ p q (hatTime N (j-1)) c₀ R d₀ + C) (e₀ : BraidSpace) :
    familySlope 1 N j ℓ p' q' e₀ (hatTime N (j-1)) (c₀+C-D) R d₀ Y =
      familySlope 1 N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀ X := by
  let a := hatTime N (j-1)
  have ha := hatTime_mem hN (j-1)
  have hc' : |c₀+C-D - (freeMinimum Y ℓ p' - freeMinimum Y ℓ q')| ≤ B := by
    rwa [hp.lag_shift hq]
  have ht' : familyMinimum Y ℓ p' q' a (c₀+C-D) R d₀ ≤ freeMinimum Y ℓ p' + 4*B := by
    dsimp [a]
    linarith only [hf,hp.2.1,ht]
  have hf' : familyMinimum X ℓ p q a (c₀+C-D + -C - -D) R d₀ =
      familyMinimum Y ℓ p' q' a (c₀+C-D) R d₀ + -C := by
    dsimp [a]
    rw [show c₀+C-D + -C - -D = c₀ by ring,hf]
    ring
  have hl (w : RationalTrajectory) := hp.gate_suffix (w:=w) hq hB hc hX hY hℓ ha hu hz ht hf
  have hr (w : RationalTrajectory) := hp.symm.gate_suffix (w:=w) hq.symm hB hc' hY hX hℓ ha hu' hz' ht' hf'
  rw [show c₀+C-D + -C - -D = c₀ by ring] at hr
  simp only [familySlope,gateSlope,one_mul,gateStatistic]
  refine congrArg sInf (Set.Subset.antisymm ?_ ?_)
  · exact suffix_statistic_subset hN hj hj' ℓ p' p e₀ hr
  exact suffix_statistic_subset hN hj hj' ℓ p p' e₀ hl

end FPP3
