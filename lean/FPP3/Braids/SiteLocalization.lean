module

public import FPP3.Braids.ActivePrefix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial decomposition and active sites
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


theorem siteMass_rival (hw : WinnerWindow X N j ℓ p R d₀ B w)
    (hw' : WinnerWindow X N j ℓ q R d₀ B w')
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hr : 0 < r) (hd : r ≤ d₀) (hB : 0 ≤ B) (hp : ‖p‖ ≤ R) (hq : ‖q‖ ≤ R)
    {k : BraidLabel} (hu : 0 < siteMass N j ℓ p q e₀ R d₀ B r w w' X k) :
    RivalPrefixes X ℓ p q (hatTime N (j-1)) (labelPosition r k) (2*d₀) (4*B) := by
  rcases lt_or_ge 0 (assigned r (w (hatTime N (j-1))) k
    (centeredMass N j ℓ p q e₀ R d₀ B w X)) with h|h
  · exact hw.active hℓ hN hj hj' he hr hd hB hp h
  refine (hw'.active hℓ hN hj hj' he hr hd hB hq (k:=k) ?_).swap
  unfold siteMass at hu
  linarith only [hu,h]

theorem siteIntegral_sum (hw : WinnerWindow X N j ℓ 0 R d₀ B (P₀ X))
    (hw' : WinnerWindow X N j ℓ p R d₀ B (P₁ X))
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hr : 0 < r) (hd : r ≤ d₀) (hr' : r ≤ R) (hB : 0 ≤ B) (hp : ‖p‖ ≤ R) :
    ∑ k ∈ siteLabels r R, siteIntegral N j ℓ 0 p e₀ R d₀ B r (P₀ X) (P₁ X) X k =
      residualSlope N j ℓ p e₀ R d₀ B P₀ P₁ X := by
  unfold siteIntegral
  rw [Finset.sum_sub_distrib,assigned_sum hr hr' hw.2.2.2.2,
    assigned_sum hr hr' hw'.2.2.2.2]
  exact (residual_decomposition hw hw' hℓ hN hj hj' he (hr.le.trans hd) hB hp).symm

end FPP3
