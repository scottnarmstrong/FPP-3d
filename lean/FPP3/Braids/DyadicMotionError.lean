module

public import FPP3.Braids.ScaleError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One simultaneous error estimate indexed by the original dyadic levels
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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem MotionObservations.chord (h : MotionObservations ν ρ C v n X)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hk : k ≤ n)
    (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) (hs : (b:ℝ)-a ≤ dyadicSize k)
    (hm : ∀ l ≤ n, R ≤ (2:ℝ)^m * motionWidth ν ρ l) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    |rationalError X a b x y| ≤ enlargedBudget ρ C v m 0 * motionGauge ν ρ (k-1) := by
  have hl := (Nat.sub_le k 1).trans hk
  have ht := hs.trans (dyadicSize_antitone (Nat.sub_le k 1))
  refine (h (k-1) hl).error hν hr hab ht (hm _ hl) ?_ hx hy
  cases k with
  | zero =>
    exact ⟨0,by simpa [dyadicRat] using ha,by simpa [dyadicRat] using hb⟩
  | succ k => exact scale_window k ha hab hb hs

theorem motionGauge_ratio (h : GaugeRatioControl ν ρ 1 K) (hK : 0 ≤ K) (hν : MomentLimit ν)
    (hr : ρ ≤ 1/3) (hk : k ≤ n) :
    motionGauge ν ρ (k-1) ≤ 2*K*dyadicSize k * (motionGauge ν ρ n/dyadicSize n) := by
  have hl := (Nat.sub_le k 1).trans hk
  have hh := (h _ _ (dyadicSize_pos n) (dyadicSize_antitone hl) (dyadicSize_le _)).2
  rw [Real.rpow_one] at hh
  have ht : dyadicSize (k-1) ≤ 2*dyadicSize k := by
    cases k with
    | zero => change dyadicSize 0 ≤ 2*dyadicSize 0; linarith only [dyadicSize_pos 0]
    | succ k =>
      rw [Nat.add_sub_cancel,dyadicSize_half]
      linarith
  refine hh.trans ?_
  have hq := motionGauge_pos hν hr n
  have he := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_right ht (dyadicSize_pos n).le) hq.le) hK
  exact he.trans_eq (by ring)

end FPP3
