module

public import FPP3.Braids.PricedConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial growth of the entrance radius and slope bounds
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


theorem powerBound_gateBudget {l r b : ℝ → ℝ} (hl : PowerBound l) (hr : PowerBound r)
    (hb : PowerBound b) (p : BraidSpace) :
    PowerBound (fun t => gateBudget (l t) p (r t) (b t)) := by
  have hp := powerBound_const (norm_nonneg p)
  exact (powerBound_two.mul hb).add ((((hl.mul (hr.add hp)).add hr).add hp).add powerBound_two)

theorem powerBound_pricedRadius (p : BraidSpace) (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound (fun t => pricedRadius p (f t) (g t)) := by
  have hp := powerBound_const (norm_nonneg p)
  have he := (powerBound_const (by norm_num : (0:ℝ) ≤ 8)).mul
    (((hf.add hg).add hp).add powerBound_two)
  have hc := (((powerBound_const (by norm_num : (0:ℝ) ≤ 4)).mul hg).add powerBound_one).mul he
  have hd := (((powerBound_const (by norm_num : (0:ℝ) ≤ 3)).mul hg).add powerBound_one).pow 2
  exact ((hf.abs.add hc).add (powerBound_two.mul hg)).add (powerBound_one.mul hd)

theorem powerBound_gateRadius {l r b : ℝ → ℝ} (hl : PowerBound l) (hr : PowerBound r)
    (hb : PowerBound b) (p : BraidSpace) :
    PowerBound (fun t => gateRadius (l t) p (r t) (b t)) :=
  powerBound_pricedRadius p (powerBound_gateBudget hl hr hb p) hb

theorem gateRadius_continuous (ℓ : ℝ) (p : BraidSpace) (R : ℝ) :
    Continuous (gateRadius ℓ p R) := by
  unfold gateRadius pricedRadius confinementRadius gateBudget
  fun_prop

theorem InterpolatedLimit.gateRadius_memLp (hν : InterpolatedLimit ν) (hℓ : 0 ≤ ℓ)
    (hR : 0 ≤ R) (p : BraidSpace) :
    MemLp (fun X => gateRadius ℓ p R (unitBudget X)) 2 (ν : Measure RationalField) :=
  hν.budget_memLp
    (powerBound_gateRadius (powerBound_const hℓ) (powerBound_const hR) powerBound_id p)
    (gateRadius_continuous ℓ p R)

end FPP3
