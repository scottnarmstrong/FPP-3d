module

public import FPP3.Braids.PricedArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Whole-interval motion and one-step cost of a priced arc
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


theorem MotionBudget.stationary (hb : MotionBudget X n R v) (hk : k ≤ n)
    (ha : 0 ≤ a) (hab : a < b) (hc : b ≤ 1)
    (hs : (b:ℝ)-a ≤ dyadicSize k) (hx : ‖x‖ ≤ R) :
    rationalCost X a b x x ≤ dyadicSize k * v^2 := by
  have hh := (abs_le.mp (hb k hk a b ha hab hc hs x x hx hx)).2
  simpa only [rationalError,kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),zero_div,
    sub_zero] using hh

theorem PricedArc.cost (h : PricedArc X a b v w) (hb : MotionBudget X n R v)
    (ha : 0 ≤ a) (hc : b ≤ 1) (hw : TracksIn a b R w)
    (hk : k ≤ n)
    (hab : a < b) (hs : (b:ℝ)-a ≤ dyadicSize k) :
    rationalCost X a b (w a) (w b) ≤ dyadicSize k * v^2 + v*dist (w a) (w b) := by
  obtain ⟨t,ht,hh⟩ := h.2 hab
  exact hh.trans (add_le_add (hb.stationary hk ha hab hc hs (hw t ht)) le_rfl)

theorem PricedArc.distance (h : PricedArc X a b v w) (hb : MotionBudget X n R v)
    (hv : 0 ≤ v) (ha : 0 ≤ a) (hc : b ≤ 1) (hw : TracksIn a b R w)
    (hk : k ≤ n)
    (hab : a ≤ b) (hs : (b:ℝ)-a ≤ dyadicSize k) :
    dist (w a) (w b) ≤ 4 * dyadicSize k * v := by
  rcases hab.eq_or_lt with rfl|hab
  · rw [dist_self]
    exact mul_nonneg (by have := dyadicSize_pos k; positivity) hv
  have hh := h.cost hb ha hc hw hk hab hs
  have hl := (abs_le.mp (hb k hk a b ha hab hc hs _ _
    (hw _ (left_mem_Icc.mpr hab.le)) (hw _ (right_mem_Icc.mpr hab.le)))).1
  apply motion_whole (show 0 < (b:ℝ)-a from sub_pos.mpr (by exact_mod_cast hab))
    hs hv dist_nonneg
  unfold rationalError kinetic at hl
  linarith only [hh,hl]

theorem PricedArc.cost_upper (h : PricedArc X a b v w) (hb : MotionBudget X n R v)
    (hv : 0 ≤ v) (ha : 0 ≤ a) (hc : b ≤ 1) (hw : TracksIn a b R w)
    (hk : k ≤ n)
    (hab : a < b) (hs : (b:ℝ)-a ≤ dyadicSize k) :
    rationalCost X a b (w a) (w b) ≤ 5 * dyadicSize k * v^2 := by
  have hh := h.cost hb ha hc hw hk hab hs
  have hl := mul_le_mul_of_nonneg_left (h.distance hb hv ha hc hw hk hab.le hs) hv
  linarith only [hh,hl]

end FPP3
