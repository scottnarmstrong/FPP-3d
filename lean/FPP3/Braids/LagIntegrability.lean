module

public import FPP3.Braids.WinnerIntegral
public import FPP3.Braids.SignedPathIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pathwise integrability in the lag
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


theorem lag_integrable {f : ℝ → ℝ} (hf : Measurable f) (h : ∀ c, |f c| ≤ C) (a b : ℝ) :
    IntegrableOn f (Icc a b) := by
  refine (integrable_const C).mono' hf.aestronglyMeasurable (ae_of_all _ ?_)
  intro x
  rw [Real.norm_eq_abs]
  exact h x

theorem WinnerWindow.defect_integrable (hw : WinnerWindow X N j ℓ p R d₀ B w)
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hd : 0 ≤ d₀) (q : BraidSpace) (a b : ℝ) :
    IntegrableOn (winnerDefect N j ℓ p q e₀ R d₀ B w X) (Icc a b) :=
  lag_integrable (winnerDefect_measurable measurable_const measurable_id measurable_const
    N j ℓ p q e₀ R d₀ B) (hw.defect_abs hℓ hN hj hj' he hd q) _ _

theorem WinnerWindow.gated_integrable (hw : WinnerWindow X N j ℓ p R d₀ B w)
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (he : ‖e₀‖ = 1) (q : BraidSpace) (a b : ℝ) :
    IntegrableOn (fun c => gatedWinner N j ℓ p q e₀ c R d₀ B X) (Icc a b) := by
  obtain ⟨hX,⟨K,h⟩,_,_,hx⟩ := hw
  exact lag_integrable (gatedWinner_measurable measurable_const measurable_id N j ℓ p q e₀ R d₀ B)
    (fun c => gatedWinner_abs hX (h.mono (le_max_left K 1)) (le_max_right _ _) hℓ
      ((norm_nonneg _).trans hx) he hN j p q c d₀ B) _ _

theorem strictHat_integrable_lag (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace)
    (P₀ P₁ : RationalField → RationalTrajectory) (X : RationalField) (a b : ℝ) :
    IntegrableOn (fun c => strictHat N j ℓ p e₀ P₀ P₁ c X) (Icc a b) := by
  refine lag_integrable ?_ (fun c => strictLag_abs
    (fun X => freeMinimum X ℓ 0) (fun X => freeMinimum X ℓ p)
    (fun X => hatDot N j ℓ 0 e₀ (P₀ X)) (fun X => hatDot N j ℓ p e₀ (P₁ X)) c X) a b
  exact Measurable.ite (measurableSet_eq_fun measurable_id measurable_const)
    measurable_const (Measurable.ite (measurableSet_lt measurable_id measurable_const)
      measurable_const measurable_const)

end FPP3
