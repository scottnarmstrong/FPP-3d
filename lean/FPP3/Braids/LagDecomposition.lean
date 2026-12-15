module

public import FPP3.Braids.LagIntegrability
public import FPP3.Braids.ResidualSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recombining the two centered responses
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


theorem winnerDefect_sum (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R)
    (hc : c₀ ≠ freeMinimum X ℓ 0 - freeMinimum X ℓ p)
    (N j : ℕ) (e₀ : BraidSpace) (d₀ B : ℝ) (P₀ P₁ : RationalField → RationalTrajectory) :
    strictHat N j ℓ p e₀ P₀ P₁ c₀ X - gatedWinner N j ℓ 0 p e₀ c₀ R d₀ B X =
      winnerDefect N j ℓ 0 p e₀ R d₀ B (P₀ X) X c₀ -
      winnerDefect N j ℓ p 0 e₀ R d₀ B (P₁ X) X (-c₀) := by
  simp only [winnerDefect,strictHat,strictLag,signedLag,ite_eq_right hc,
    gatedWinner_reverse hX hℓ hR]
  rcases hc.lt_or_gt with hh|hh
  · rw [ite_eq_left hh,ite_eq_right hh.not_gt,ite_eq_left (by linarith only [hh])]
    ring
  rw [ite_eq_right hh.not_gt,ite_eq_left hh,ite_eq_right (by linarith only [hh]),sub_zero]

theorem residual_decomposition (hw : WinnerWindow X N j ℓ 0 R d₀ B (P₀ X))
    (hw' : WinnerWindow X N j ℓ p R d₀ B (P₁ X))
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hd : 0 ≤ d₀) (hB : 0 ≤ B) (hp : ‖p‖ ≤ R) :
    residualSlope N j ℓ p e₀ R d₀ B P₀ P₁ X =
      centeredIntegral N j ℓ 0 p e₀ R d₀ B (P₀ X) X -
      centeredIntegral N j ℓ p 0 e₀ R d₀ B (P₁ X) X := by
  have hR := (norm_nonneg _).trans hp
  have ht := hw'.defect_abs hℓ hN hj hj' he hd 0
  have hi (a b : ℝ) := lag_integrable
    (winnerDefect_measurable (show Measurable (fun _ : ℝ => X) from measurable_const)
      (show Measurable (fun c : ℝ => -c) from measurable_id.neg) (show Measurable (fun _ : ℝ => P₁ X) from measurable_const)
      N j ℓ p 0 e₀ R d₀ B) (fun c => ht (-c)) a b
  rw [residualSlope,signedPathIntegral,gatedIntegral,
    hw.integral_eq hℓ hN hj hj' he hd hB (by simpa using hR) p,
    hw'.reflect_eq hℓ hN hj hj' he hd hB hp 0,dist_zero_left,
    ← integral_sub (strictHat_integrable_lag _ _ _ _ _ _ _ _ _ _) (hw.gated_integrable hℓ hN he p _ _),
    ← integral_sub (hw.defect_integrable hℓ hN hj hj' he hd p _ _) (hi _ _)]
  have hh : ∀ᵐ c : ℝ, c ≠ freeMinimum X ℓ 0 - freeMinimum X ℓ p :=
    ae_iff.mpr (by simp)
  exact integral_congr_ae (ae_restrict_of_ae (hh.mono fun _ hc =>
    winnerDefect_sum hw.1.2.1 (zero_le_one.trans hℓ) hR hc N j e₀ d₀ B P₀ P₁))

end FPP3
