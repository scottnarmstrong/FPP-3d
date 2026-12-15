module

public import FPP3.Braids.ArcWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every correction in a near-arc trial has the required price scale
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}


theorem ArcWindow.price (h : ArcWindow r a b s B) (hc : LocalCorrection X r L)
    (hL : 0 ≤ L) (hH : 1 ≤ H) (hM : 1 ≤ M) (hb : B ≤ U) (hu' : u ≤ U)
    (hi : u₁ ∈ Icc a b) (hj : v₁ ∈ Icc a b)
    (hu : arcDuration s u₁ ≤ 2*U) (hv : arcDuration s v₁ ≤ 2*U)
    (hx : ‖x‖ ≤ 3*M*pathScale H U) (hy : ‖y‖ ≤ 3*M*pathScale H U) :
    u * |arcError X u₁ v₁ x y| ≤ 9 * L * (M * (pathScale H U)^2) := by
  rcases lt_trichotomy u₁ v₁ with he | rfl | he
  · rw [arcError_ordered X he.le]
    exact pathScale_correction hc hL hH (h.1.trans hb) hM hu'
      (h.horizon hb hi.1 hj.2 hu hv) he hx hy
  · have hm := zero_le_one.trans hM
    simp only [arcError,arcCost_self,arcDuration_self,kinetic,mul_zero,div_zero,sub_zero,
      abs_zero]
    positivity
  rw [arcError_comm,arcError_ordered X he.le]
  exact pathScale_correction hc hL hH (h.1.trans hb) hM hu'
    (h.horizon hb hj.1 hi.2 hv hu) he hy hx

theorem ArcTrial.error (h : ArcTrial w a b s H B M) (hw : ArcWindow r a b s B)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hb : B ≤ U) (hu' : u ≤ U)
    (hi : u₁ ∈ Icc a b) (hj : v₁ ∈ Icc a b)
    (hu : arcDuration s u₁ ≤ 2*U) (hv : arcDuration s v₁ ≤ 2*U) :
    u * |arcError X u₁ v₁ (w u₁) (w v₁)| ≤ 9 * L * (M * (pathScale H U)^2) :=
  hw.price hc hL h.1 h.2.2.1 hb hu' hi hj hu hv (h.norm hb hi hu) (h.norm hb hj hv)

end FPP3
