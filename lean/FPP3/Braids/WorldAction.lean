module

public import FPP3.Braids.LocalAction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Returning a local path and its action to the original coordinates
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


theorem worldTrack_at (hr : 0 < r) (W : ℝ) (t : ℚ) (z : BraidSpace)
    (w : RationalTrajectory) (s : ℚ) :
    worldTrack W r t z w (worldTime r t s) = worldPoint W z (w s) := by
  rw [worldTrack,localTime_world hr]

theorem worldTrack_local (hr : 0 < r) (hW : 0 < W) (t : ℚ) (z : BraidSpace)
    (w : RationalTrajectory) :
    worldTrack W r t z (localTrack W r t z w) = w := by
  funext s
  rw [worldTrack,localTrack_at hr,worldPoint_local hW]

theorem localTrack_world (hr : 0 < r) (hW : 0 < W) (t : ℚ) (z : BraidSpace)
    (w : RationalTrajectory) :
    localTrack W r t z (worldTrack W r t z w) = w := by
  funext s
  rw [localTrack,worldTrack_at hr,localPoint_world hW]

theorem worldTrack_action (hr : 0 < r) (hQ : 0 < localGauge ν r)
    (hab : a ≤ b) (h : ActionLe (localField ν hr t z X) w (Icc a b) a b C) :
    ActionLe X (worldTrack (localWidth ν r) r t z w)
      (Icc (worldTime r t a) (worldTime r t b)) (worldTime r t a) (worldTime r t b)
      (C * localGauge ν r) := by
  have hh := localTime_strict hr t
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff hab).mp h
  refine actionLe_of_budget ⟨fun i => p (localTime r t i) * localGauge ν r,?_,?_⟩
  · dsimp only
    rw [localTime_world hr,localTime_world hr,← sub_mul]
    exact mul_le_mul_of_nonneg_right hp hQ.le
  intro i hi j hj hij
  have hu := hh.monotone.mapsTo_Icc hi
  have hv := hh.monotone.mapsTo_Icc hj
  rw [localTime_world hr,localTime_world hr] at hu hv
  have he := hp' _ hu _ hv (hh hij)
  change localField ν hr t z X _ (_,_) ≤ _ at he
  rw [← rationalCost_apply _ (hh hij),localField_cost,worldTime_local hr,worldTime_local hr,
    rationalCost_apply _ hij,div_le_iff₀ hQ,sub_mul] at he
  exact he

theorem localTrack_action_iff (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r) (t : ℚ) (z : BraidSpace) (hab : a ≤ b) :
    ActionLe (localField ν hr t z X) (localTrack (localWidth ν r) r t z w)
        (Icc a b) a b C ↔
      ActionLe X w (Icc (worldTime r t a) (worldTime r t b))
        (worldTime r t a) (worldTime r t b) (C * localGauge ν r) := by
  constructor
  · intro h
    have hh := worldTrack_action hr hQ hab h
    rwa [worldTrack_local hr hW] at hh
  intro h
  have hh := localTrack_action hr hW hQ t z hab h
  rwa [mul_div_cancel_right₀ _ hQ.ne'] at hh

end FPP3
