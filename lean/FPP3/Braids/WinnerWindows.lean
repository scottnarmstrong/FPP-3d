module

public import FPP3.Braids.SiteReadyTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every noninitial window is valid on the same event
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


theorem winnerWindow_failure (hw : Optimum ν ℓ 0 P₀) (hw' : Optimum ν ℓ p P₁)
    (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ t) (hd : 0 ≤ d₀) (hd' : d₀ ≤ 1)
    (hj : j ≤ 2^n) (s H : ℝ) :
    (ν : Measure RationalField).real
      {X | ¬ (WinnerWindow X (2^n) j ℓ 0 ((2^n:ℕ):ℝ) d₀ B (P₀ X) ∧
              WinnerWindow X (2^n) j ℓ p ((2^n:ℕ):ℝ) d₀ B (P₁ X))}
      ≤ (ν : Measure RationalField).real {X | ¬SiteReady X n ℓ d₀ B t s H} := by
  have hz : ‖(0:BraidSpace)‖ ≤ t := by rw [norm_zero]; exact (norm_nonneg _).trans hp
  rw [Nat.cast_pow,Nat.cast_ofNat]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hw.unique_free hν hℓ,hw'.unique_free hν hℓ] with X hu hu'
  intro he h
  exact he ⟨SiteReady.window h hu hz hd hd' hj,SiteReady.window h hu' hp hd hd' hj⟩

end FPP3
