module

public import FPP3.Braids.SharedCross
public import FPP3.Braids.GatedObservable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrability and cancellation under independent interiors with common exterior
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


theorem Optimum.shared_hat_zero (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hj : j ≤ N) (q : BraidSpace) :
    (∫ z, freeMinimum z.1 ℓ q * hatDot N j ℓ p e₀ (P₀ z.2)
      ∂sharedLaw (ν : Measure RationalField) (hatExterior_measurable N j)) = 0 :=
  (hw.tangent hν hℓ he hN hj).shared_cross (coupled_hats hν hN hj e₀)
    (hatExterior_measurable N j) (hatExterior_shift N j e₀)
    (freeMinimum_measurable ℓ q) (freeMinimum_memLp hν hℓ q) (hw.hat_memLp hν hℓ he hN j)

theorem gatedWinner_memLp (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R)
    (he : ‖e₀‖ = 1) (hN : 0 < N) (j : ℕ) (p q : BraidSpace) (c₀ d₀ B : ℝ) :
    MemLp (gatedWinner N j ℓ p q e₀ c₀ R d₀ B) 2 (ν : Measure RationalField) := by
  refine (hν.gatedBudget_memLp (zero_le_one.trans hℓ) hR p q N).mono
    (gatedWinner_measurable measurable_id measurable_const N j ℓ p q e₀ R d₀ B).aestronglyMeasurable ?_
  filter_upwards [hν.regular,hν.unit_budget] with X hX hu
  rw [Real.norm_eq_abs,Real.norm_eq_abs]
  exact (gatedWinner_abs hX hu (one_le_unitBudget X) hℓ hR he hN j p q c₀ d₀ B).trans (le_abs_self _)

theorem gatedPair_memLp (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R)
    (he : ‖e₀‖ = 1) (hN : 0 < N) (j : ℕ) (p q : BraidSpace) (c₀ d₀ B : ℝ) :
    MemLp (gatedPair N j ℓ p q e₀ c₀ R d₀ B) 2
      (sharedLaw (ν : Measure RationalField) (hatExterior_measurable N j)) := by
  have h₁ := (familySlope_memLp hν hℓ (hatTime_mem hN (j-1)) hR he hN j p q c₀ d₀
    (abs_one (α:=ℝ))).comp_measurePreserving
      (sharedLaw_first (ν : Measure RationalField) (hatExterior_measurable N j))
  have h₂ := (familySlope_memLp hν hℓ (hatTime_mem hN (j-1)) hR he hN j q p (-c₀) d₀
    (abs_one (α:=ℝ))).comp_measurePreserving
      (sharedLaw_second (ν : Measure RationalField) (hatExterior_measurable N j))
  refine (h₂.norm.add h₁.norm).mono'
    (gatedPair_measurable N j ℓ p q e₀ c₀ R d₀ B).aestronglyMeasurable ?_
  exact ae_of_all _ fun z => by
    simp only [Pi.add_apply,Function.comp_apply,Real.norm_eq_abs]
    exact gatedPair_abs _ _ _ _ _ _ _ _ _ _ _

end FPP3
