module

public import FPP3.Braids.ControlledWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A two-sided bound for the comparison threshold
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


theorem ControlledWindow.cap_lower (hw : ControlledWindow X ℓ a b R d₀ B)
    (hX : RegularField X) (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ)
    (ha : a ∈ Icc (0:ℚ) 1) (hR : 0 ≤ R) (p q : BraidSpace) (c₀ : ℝ) :
    min (freeMinimum X ℓ p) (freeMinimum X ℓ q+c₀) - B/100 ≤
      comparisonCap X ℓ p q a b c₀ R := by
  obtain ⟨x,hx,hx'⟩ :=
    (comparisonCap_attained hX.2.1 (zero_le_one.trans hℓ) p q a b c₀ hR).1
  rw [← hx',capProfile]
  rw [mem_closedBall,dist_zero_right] at hx
  have hd := (abs_le.mp (hw.2 x hx).1).2
  rcases min_choice (arrivalPrice X ℓ p a x) (arrivalPrice X ℓ q a x + c₀) with hh|hh
  · rw [hh]
    have hm := freeMinimum_le_through hX.1 hX.2.1 h hℓ p x ha
    unfold throughPrice at hm
    linarith only [hm,hd,min_le_left (freeMinimum X ℓ p) (freeMinimum X ℓ q+c₀)]
  rw [hh]
  have hm := freeMinimum_le_through hX.1 hX.2.1 h hℓ q x ha
  unfold throughPrice at hm
  linarith only [hm,hd,min_le_right (freeMinimum X ℓ p) (freeMinimum X ℓ q+c₀)]

theorem ControlledWindow.cap_upper (hw : ControlledWindow X ℓ a b R d₀ B)
    (hX : RegularField X) (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ)
    (ha : a ∈ Icc (0:ℚ) 1) (hp : FreeNear X ℓ p 0 w) (hq : FreeNear X ℓ q 0 w')
    (hx : ‖w a‖ ≤ R) (hy : ‖w' a‖ ≤ R) (c₀ : ℝ) :
    comparisonCap X ℓ p q a b c₀ R - B/100 ≤
      min (freeMinimum X ℓ p) (freeMinimum X ℓ q+c₀) := by
  have hc := (comparisonCap_attained hX.2.1 (zero_le_one.trans hℓ) p q a b c₀
    ((norm_nonneg _).trans hx)).2
  have hu (z : BraidSpace) (hz : ‖z‖ ≤ R) :=
    hc (show capProfile X ℓ p q a b c₀ z ∈ capProfile X ℓ p q a b c₀ '' closedBall 0 R from
      ⟨z,by simpa only [mem_closedBall,dist_zero_right] using hz,rfl⟩)
  apply le_min
  · have hh := hp.through_eq hX.1 hX.2.1 h hℓ ha
    have hh' := hu _ hx
    unfold throughPrice at hh
    unfold capProfile at hh'
    linarith only [hh,hh',(abs_le.mp (hw.2 _ hx).1).1,
      min_le_left (arrivalPrice X ℓ p a (w a)) (arrivalPrice X ℓ q a (w a)+c₀)]
  have hh := hq.through_eq hX.1 hX.2.1 h hℓ ha
  have hh' := hu _ hy
  unfold throughPrice at hh
  unfold capProfile at hh'
  linarith only [hh,hh',(abs_le.mp (hw.2 _ hy).1).1,
    min_le_right (arrivalPrice X ℓ p a (w' a)) (arrivalPrice X ℓ q a (w' a)+c₀)]

end FPP3
