module

public import FPP3.Braids.MatchedWinner
public import FPP3.Braids.SiteContribution
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pointwise agreement of the centered one-sided response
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


theorem PriceMatch.defect (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hq : PriceMatch X Y ℓ q q' (hatTime N (j-1)) (20*B) D)
    (hw : WinnerPair X N j ℓ p q R d₀ B w w')
    (hz : WinnerPair Y N j ℓ p' q' R d₀ B w₁ w₂)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (hv : v ∈ Icc 0 B) (e₀ : BraidSpace) :
    centeredDefect N j ℓ p' q' e₀ R d₀ B w₁ Y v =
      centeredDefect N j ℓ p q e₀ R d₀ B w X v := by
  let c₀ := freeMinimum X ℓ p - freeMinimum X ℓ q + v
  have hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B := by
    rw [show c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q) = v by dsimp [c₀]; ring,
      abs_of_nonneg hv.1]
    exact hv.2
  have he : freeMinimum Y ℓ p' - freeMinimum Y ℓ q' + v = c₀+C-D := by
    dsimp [c₀]
    rw [hp.2.1,hq.2.1]
    ring
  have ht := hp.gated_winner hq hw hz hB hℓ hN hj hj' hc e₀
  have hs := suffix_hat_eq (hp.hat_suffix hw.1 hz.1 hB hℓ hN) hN hj hj' ℓ p p' e₀
  have hm : freeMinimum Y ℓ p' - freeMinimum Y ℓ q' < c₀+C-D ↔
      freeMinimum X ℓ p - freeMinimum X ℓ q < c₀ := by
    rw [hp.2.1,hq.2.1]
    constructor <;> intro hh <;> linarith
  dsimp only [centeredDefect]
  rw [he]
  unfold winnerDefect
  rw [ht,hs]
  by_cases hh : freeMinimum X ℓ p - freeMinimum X ℓ q < c₀
  · rw [ite_eq_left (hm.mpr hh),ite_eq_left hh]
  rw [ite_eq_right (hh ∘ hm.mp),ite_eq_right hh]

theorem PriceMatch.assigned (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hq : PriceMatch X Y ℓ q q' (hatTime N (j-1)) (20*B) D)
    (hw : WinnerPair X N j ℓ p q R d₀ B w w')
    (hz : WinnerPair Y N j ℓ p' q' R d₀ B w₁ w₂)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (e₀ : BraidSpace) (r : ℝ) (k : BraidLabel) :
    assigned r (w₁ (hatTime N (j-1))) k (centeredIntegral N j ℓ p' q' e₀ R d₀ B w₁ Y) =
      assigned r (w (hatTime N (j-1))) k (centeredIntegral N j ℓ p q e₀ R d₀ B w X) ∧
    assigned r (w₁ (hatTime N (j-1))) k (centeredMass N j ℓ p' q' e₀ R d₀ B w₁ Y) =
      assigned r (w (hatTime N (j-1))) k (centeredMass N j ℓ p q e₀ R d₀ B w X) := by
  have he := hp.hat_suffix hw.1 hz.1 hB hℓ hN (left_mem_Icc.mpr (hatTime_mem hN _).2)
  have hh (v : ℝ) (hv : v ∈ Icc 0 B) := hp.defect hq hw hz hB hℓ hN hj hj' hv e₀
  rw [← he]
  exact ⟨congrArg _ (setIntegral_congr_fun measurableSet_Icc hh),
    congrArg _ (setIntegral_congr_fun measurableSet_Icc fun v hv => congrArg abs (hh v hv))⟩

end FPP3
