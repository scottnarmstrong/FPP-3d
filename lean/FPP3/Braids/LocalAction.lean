module

public import FPP3.Braids.LocalCost
public import FPP3.Braids.ChordSlack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transporting a full path action through a change of site coordinates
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


theorem localTrack_action (hr : 0 < r) (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r)
    (t : ℚ) (z : BraidSpace) (hab : a ≤ b)
    (h : ActionLe X w (Icc (worldTime r t a) (worldTime r t b))
      (worldTime r t a) (worldTime r t b) C) :
    ActionLe (localField ν hr t z X) (localTrack (localWidth ν r) r t z w)
      (Icc a b) a b (C / localGauge ν r) := by
  have hh := worldTime_strict hr t
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff (hh.monotone hab)).mp h
  refine actionLe_of_budget ⟨fun i => p (worldTime r t i) / localGauge ν r,?_,?_⟩
  · rw [← sub_div]
    exact div_le_div_of_nonneg_right hp hQ.le
  intro i hi j hj hij
  have hc := hp' _ (hh.monotone.mapsTo_Icc hi) _ (hh.monotone.mapsTo_Icc hj) (hh hij)
  change X _ (_,_) ≤ _ at hc
  change localField ν hr t z X _ (_,_) ≤ _ / localGauge ν r - _ / localGauge ν r
  rw [← rationalCost_apply _ hij,localTrack_cost hr hW,rationalCost_apply _ (hh hij),← sub_div]
  exact div_le_div_of_nonneg_right hc hQ.le

theorem action_to_local (hr : 0 < r) (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r)
    (t : ℚ) (z : BraidSpace) (hab : a ≤ b) (h : ActionLe X w (Icc a b) a b C) :
    ActionLe (localField ν hr t z X) (localTrack (localWidth ν r) r t z w)
      (Icc (localTime r t a) (localTime r t b)) (localTime r t a) (localTime r t b)
      (C / localGauge ν r) := by
  refine localTrack_action hr hW hQ t z ((localTime_strict hr t).monotone hab) ?_
  rwa [worldTime_local hr,worldTime_local hr]

theorem ChordSlack.localize (h : ChordSlack X a b K w) (hr : 0 < r)
    (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r) (t : ℚ) (z : BraidSpace) :
    ChordSlack (localField ν hr t z X) (localTime r t a) (localTime r t b)
      (K / localGauge ν r) (localTrack (localWidth ν r) r t z w) := by
  intro i j hi hij hj
  have hh := worldTime_strict hr t
  have hu := hh.monotone hi
  have hv := hh.monotone hj
  rw [worldTime_local hr] at hu hv
  rw [localTrack_cost hr hW,← add_div]
  exact localTrack_action hr hW hQ t z hij.le (h _ _ hu (hh hij) hv)

end FPP3
