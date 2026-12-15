module

public import FPP3.Braids.ResidualPower
public import FPP3.Braids.SiteTotal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The price of discarding bad windows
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


theorem hatSite_estimate (hν : InterpolatedLimit ν) (hw : Optimum ν ℓ 0 P₀)
    (hw' : Optimum ν ℓ p P₁) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N)
    (hj : j ≤ N) (hj' : 0 < j) (hl : ℓ ≤ N) (hr : 0 < r) (hd : r ≤ d₀)
    (hd' : d₀ ≤ 1) (hB : 0 ≤ B) (hB' : B ≤ 1) (ht : ‖p‖ ≤ t) (ht' : t ≤ N)
    (hm : (ν : Measure RationalField).real
      {X | ¬ (WinnerWindow X N j ℓ 0 N d₀ B (P₀ X) ∧ WinnerWindow X N j ℓ p N d₀ B (P₁ X))}
        ≤ 1 / (N:ℝ)^16) :
    |(∫ X, residualSlope N j ℓ p e₀ N d₀ B P₀ P₁ X ∂(ν : Measure RationalField)) -
       ∑ k ∈ siteLabels r N, ∫ X, siteIntegral N j ℓ 0 p e₀ N d₀ B r (P₀ X) (P₁ X) X k
         ∂(ν : Measure RationalField)| ≤ residualMoment ν t / (N:ℝ)^3 := by
  let G (k : BraidLabel) (X : RationalField) :=
    siteIntegral N j ℓ 0 p e₀ N d₀ B r (P₀ X) (P₁ X) X k
  have hh (k : BraidLabel) : Integrable (G k) (ν : Measure RationalField) :=
    (site_integrable hw.1 hw'.1 (hr.le.trans hd) hB ν N j ℓ 0 p e₀ N r k).1
  have hi : Integrable (residualSlope N j ℓ p e₀ N d₀ B P₀ P₁) (ν : Measure RationalField) :=
    (signedPath_integrable hw hw' hν hℓ he hN hj).sub
      (gatedIntegral_integrable hν hℓ (Nat.cast_nonneg N) he hN j p d₀ B)
  have hn : 1 ≤ (N:ℝ) := by exact_mod_cast hN
  have hp := ht.trans ht'
  have hu : ∀ k ∈ siteLabels r N, Integrable (G k) (ν : Measure RationalField) := fun _ _ => hh _
  rw [← integral_finsetSum _ hu]
  refine difference_power hi (integrable_finsetSum _ hu)
    (residualMoment_finite hν ((norm_nonneg _).trans ht)) (by positivity : 0 < (N:ℝ)) ?_ ?_
  · filter_upwards [hν.regular,hν.unit_budget,hw.2,hw'.2] with X hX hx hu₁ hu₂
    exact (add_le_add le_rfl (siteIntegral_sum_abs _ (hr.le.trans hd) hB N j ℓ 0 p e₀ N r
      (P₀ X) (P₁ X) X)).trans (residual_budget_abs hX hx (one_le_unitBudget X) hℓ he hN
        (Nat.cast_nonneg _) hl le_rfl hp hu₁ hu₂ ht j (hr.le.trans hd) hd' hB')
  refine (measureReal_mono ?_).trans hm
  exact fun X hx hy => hx (siteIntegral_sum hy.1 hy.2 hℓ hN hj hj' he hr hd
    (hd.trans (hd'.trans hn)) hB hp).symm

end FPP3
