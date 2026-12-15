module

public import FPP3.Braids.ActionCutEvent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gluing compact path observations on adjacent time intervals
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {F F' : MeasurableSpace RationalField}


def VisibleAction (F : MeasurableSpace RationalField) (E : Set BraidSpace) (a b : ℚ) :=
  ∀ (B H : ℝ), 0 ≤ H → ∀ L, IsCompact L → L ⊆ pathWindow (Icc a b) E B H →
    ∀ c, MeasurableSet[F] (actionHit L (Icc a b) a b c)

theorem VisibleAction.compact (h : VisibleAction F E a b) (hH : 0 ≤ H)
    (hL : L ⊆ pathWindow (Icc a b) E B H) (c : ℝ) :
    @CompactObservation RationalField RationalTrajectory F _ L
      (fun X w => ActionLe X w (Icc a b) a b c) :=
  ⟨fun X => actionLe_closed_path X _ _ _ _,fun _ hk hc => h _ _ hH _ hc (hk.trans hL) c⟩

theorem pathWindow_interval (ha : a ≤ s) (hb : t ≤ b) :
    pathWindow (Icc a b) E B H ⊆ pathWindow (Icc s t) E B H := by
  intro w hw
  have he := Icc_subset_Icc ha hb
  exact ⟨hw.1,fun i hi => hw.2.1 i (he hi),fun i hi j hj => hw.2.2 i (he hi) j (he hj)⟩

theorem VisibleAction.join (hl : VisibleAction (fieldView F) E a l)
    (hr : VisibleAction (fieldView F) E l b) (ha : a ≤ l) (hb : l ≤ b) :
    VisibleAction (fieldView F) E a b := by
  intro B H hH K hK hk c
  refine fieldView_congr (A:=cutObservation a l b K c) ?_
    (fun X hX => actionHit_cut hX hK ha hb)
  refine MeasurableSet.iInter fun n => MeasurableSet.iUnion fun q => ?_
  let : MeasurableSpace RationalField := fieldView F
  have h₁ := hl.compact hH (hk.trans (pathWindow_interval le_rfl hb)) q
  have h₂ := hr.compact hH (hk.trans (pathWindow_interval ha le_rfl)) (c + dyadicSize n - q)
  exact (h₁.and h₂).measurable hK

end FPP3
