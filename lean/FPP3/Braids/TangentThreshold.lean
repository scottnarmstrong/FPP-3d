module

public import FPP3.Braids.TangentMinimum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing a slope against arbitrary exterior thresholds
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}


theorem TangentBound.threshold (h : TangentBound P L V D₀ K) (hm : Measurable U)
    (hi : Integrable U P) (hu : ShiftFixed L U) (ha : MeasurableSet A)
    (hy : ∀ x ∈ A, V x ≤ U x) (hn : ∀ x ∉ A, U x ≤ V x) :
    TangentBound P L (fun x => min (V x) (U x)) (A.indicator D₀) K := by
  classical
  have hh := h.choose (TangentBound.fixed hm hi hu) ha hy hn
  rw [max_eq_left h.1] at hh
  have he : A.piecewise D₀ (fun _ => 0) = A.indicator D₀ := by
    funext x
    by_cases hx : x ∈ A
    · rw [piecewise_eq_of_mem A _ _ hx,indicator_of_mem hx]
    rw [piecewise_eq_of_notMem A _ _ hx,indicator_of_notMem hx]
  rwa [he] at hh

theorem TangentBound.below (h : TangentBound P L V D₀ K) (hm : Measurable U)
    (hi : Integrable U P) (hu : ShiftFixed L U) :
    TangentBound P L (fun x => min (V x) (U x)) ({x | V x ≤ U x}.indicator D₀) K :=
  h.threshold hm hi hu (measurableSet_le h.2.1 hm) (fun _ h => h)
    (fun _ h => (lt_of_not_ge h).le)

theorem TangentBound.strictly_below (h : TangentBound P L V D₀ K) (hm : Measurable U)
    (hi : Integrable U P) (hu : ShiftFixed L U) :
    TangentBound P L (fun x => min (V x) (U x)) ({x | V x < U x}.indicator D₀) K :=
  h.threshold hm hi hu (measurableSet_lt h.2.1 hm) (fun _ h => le_of_lt h)
    (fun _ h => le_of_not_gt h)

theorem TangentBound.centered [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K)
    (hl : CoupledShifts P L) (ha : ShiftEvent L A) (hm : Measurable U)
    (hi : Integrable U P) (hu : ShiftFixed L U) :
    (∫ x in A ∩ {x | V x ≤ U x}, D₀ x ∂P) = 0 := by
  have hh := ((h.below hm hi hu).indicator ha).mean hl
  rwa [Set.indicator_indicator,integral_indicator (ha.1.inter (measurableSet_le h.2.1 hm))] at hh

end FPP3
