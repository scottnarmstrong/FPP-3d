module

public import FPP3.Braids.WorldWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Space, time and price coordinates for a conditioning box
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}


noncomputable def boxField {r : ℚ} (hr : 0 < r) (W Q : ℝ) (t : ℚ) (z : BraidSpace)
    (X : RationalField) : RationalField :=
  stretchField hr W Q (translateRational t z X)

theorem boxField_eval (hr : 0 < r) (W Q : ℝ) (t : ℚ) (z : BraidSpace)
    (X : RationalField) (i : RationalStep) (x y : BraidSpace) :
    boxField hr W Q t z X i (x,y) = X (translateStep t (stretchStep hr i))
      (worldPoint W z x,worldPoint W z y) / Q := rfl

theorem boxField_cost (hr : 0 < r) (W Q : ℝ) (t : ℚ) (z : BraidSpace)
    (X : RationalField) (a b : ℚ) (x y : BraidSpace) :
    rationalCost (boxField hr W Q t z X) a b x y =
      rationalCost X (worldTime r t a) (worldTime r t b)
        (worldPoint W z x) (worldPoint W z y) / Q := by
  by_cases hab : a < b
  · rw [rationalCost_apply _ hab,rationalCost_apply _ (worldTime_strict hr t hab)]
    rfl
  have hh : ¬ worldTime r t a < worldTime r t b :=
    fun h => hab ((worldTime_strict hr t).lt_iff_lt.mp h)
  simp [rationalCost,hab,hh]

theorem boxField_action (hr : 0 < r) (hQ : 0 < Q) (t : ℚ) (z : BraidSpace)
    (hab : a ≤ b) :
    ActionLe (boxField hr W Q t z X) w (Icc a b) a b C ↔
      ActionLe X (worldTrack W r t z w)
        (Icc (worldTime r t a) (worldTime r t b))
        (worldTime r t a) (worldTime r t b) (C * Q) := by
  constructor
  · intro h
    have hh := localTime_strict hr t
    obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff hab).mp h
    refine actionLe_of_budget ⟨fun i => p (localTime r t i) * Q,?_,?_⟩
    · dsimp only
      rw [localTime_world hr,localTime_world hr,← sub_mul]
      exact mul_le_mul_of_nonneg_right hp hQ.le
    intro i hi j hj hij
    have hu := hh.monotone.mapsTo_Icc hi
    have hv := hh.monotone.mapsTo_Icc hj
    rw [localTime_world hr,localTime_world hr] at hu hv
    have he := hp' _ hu _ hv (hh hij)
    change boxField hr W Q t z X _ (_,_) ≤ _ at he
    rw [← rationalCost_apply _ (hh hij),boxField_cost,worldTime_local hr,worldTime_local hr,
      rationalCost_apply _ hij,div_le_iff₀ hQ,sub_mul] at he
    exact he
  intro h
  have hh := worldTime_strict hr t
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff (hh.monotone hab)).mp h
  refine actionLe_of_budget ⟨fun i => p (worldTime r t i) / Q,?_,?_⟩
  · rw [← sub_div,div_le_iff₀ hQ]
    exact hp
  intro i hi j hj hij
  have hc := hp' _ (hh.monotone.mapsTo_Icc hi) _ (hh.monotone.mapsTo_Icc hj) (hh hij)
  change X _ (worldTrack _ _ _ _ _ _,worldTrack _ _ _ _ _ _) ≤ _ at hc
  rw [worldTrack_at hr,worldTrack_at hr] at hc
  change boxField hr W Q t z X _ (_,_) ≤ _ / Q - _ / Q
  rw [← rationalCost_apply _ hij,boxField_cost,rationalCost_apply _ (hh hij),← sub_div]
  exact div_le_div_of_nonneg_right hc hQ.le

end FPP3
