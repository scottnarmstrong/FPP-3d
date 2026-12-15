module

public import FPP3.Braids.MatchedResponse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Both observable competitors and the winning entrance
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


theorem PriceMatch.gated_winner (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hq : PriceMatch X Y ℓ q q' (hatTime N (j-1)) (20*B) D)
    (hw : WinnerPair X N j ℓ p q R d₀ B w w')
    (hz : WinnerPair Y N j ℓ p' q' R d₀ B w₁ w₂)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B) (e₀ : BraidSpace) :
    gatedWinner N j ℓ p' q' e₀ (c₀+C-D) R d₀ B Y =
      gatedWinner N j ℓ p q e₀ c₀ R d₀ B X := by
  have hc' : |-c₀ - (freeMinimum X ℓ q - freeMinimum X ℓ p)| ≤ B := by
    rw [show -c₀ - (freeMinimum X ℓ q - freeMinimum X ℓ p) =
      -(c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)) by ring,abs_neg]
    exact hc
  have hl := hp.response hq hw hz hB hℓ hN hj hj' hc e₀
  have hr := hq.response hp hw.swap hz.swap hB hℓ hN hj hj' hc' e₀
  have hR := (norm_nonneg _).trans hw.2.2.1
  rw [gatedWinner_response hz.1.1.2.1 (zero_le_one.trans hℓ) hR,
    gatedWinner_response hw.1.1.2.1 (zero_le_one.trans hℓ) hR,
    show -(c₀+C-D) = -c₀+D-C by ring,hl,hr]

theorem PriceMatch.hat_suffix
    (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hw : WinnerWindow X N j ℓ p R d₀ B w) (hz : WinnerWindow Y N j ℓ p' R d₀ B w₁)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) :
    (Icc (hatTime N (j-1)) 1).EqOn w w₁ := by
  obtain ⟨hX,⟨K,hx⟩,h₁,_⟩ := hw
  obtain ⟨hY,⟨H,hy⟩,h₂,_⟩ := hz
  exact hp.suffix hX hY hx hy hℓ (hatTime_mem hN _) (by positivity) h₁.1 h₂

end FPP3
