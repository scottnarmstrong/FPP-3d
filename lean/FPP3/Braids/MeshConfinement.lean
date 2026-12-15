module

public import FPP3.Braids.SmallWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confinement and separation on short initial intervals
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


theorem freeControl_dyadic (hK : 1 ≤ K) (ht : 0 ≤ t) :
    ∀ᶠ n in atTop, freeControl (meshBudget K (dyadicSize n)) t ≤ (2:ℝ)^n := by
  have hh := (powerBound_meshBudget (zero_le_one.trans hK)).free (powerBound_const ht)
  filter_upwards [hh.dyadic_le] with n hn
  rwa [meshBudget,dyadic_meshLog]

theorem freeControl_early (hK : 1 ≤ K) (ht : 0 ≤ t) (hβ : 0 < β) (hδ : 0 < δ) :
    ∀ᶠ n in atTop,
      freeControl (meshBudget K (dyadicSize n)) t * √((dyadicSize n)^β) ≤ δ := by
  have hh := (powerBound_const (zero_le_one.trans hK)).mul
    ((powerBound_const zero_le_one).add (powerBound_id.pow 2))
  have hi := (hh.free (powerBound_const ht)).mesh_small (div_pos hβ (by norm_num : (0:ℝ)<2)) hδ
  filter_upwards [dyadicSize_small.eventually hi] with n hn
  rw [Real.sqrt_eq_rpow,← Real.rpow_mul (dyadicSize_pos n).le,mul_one_div]
  exact hn
end FPP3
