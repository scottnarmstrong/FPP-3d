module

public import FPP3.Braids.SlicePieces
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The observations inside and outside an arbitrary rational time slab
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


@[instance_reducible]
noncomputable def bandInfo (s t : ℚ) : MeasurableSpace RationalField :=
  MeasurableSpace.comap (restrictRational s t) inferInstance

@[instance_reducible]
def restInfo (s t : ℚ) : MeasurableSpace RationalField :=
  MeasurableSpace.generateFrom (outsideEvents s t)

theorem bandInfo_le (s t : ℚ) : bandInfo s t ≤ inferInstanceAs (MeasurableSpace RationalField) :=
  (restrictRational_continuous s t).measurable.comap_le

theorem restInfo_le (s t : ℚ) : restInfo s t ≤ inferInstanceAs (MeasurableSpace RationalField) :=
  le_sup_left.trans (exteriorInfo_le s t ∅)

theorem bandInfo_evaluation (hs : (s:ℝ) ≤ stepStart i) (ht : stepEnd i ≤ t) :
    Measurable[bandInfo s t] (fun X : RationalField => X i) := by
  have he : (fun X : RationalField => X i) = (fun X : RationalField => X i) ∘
      restrictRational s t := funext fun X => (restrictRational_eq hs ht X).symm
  rw [he]
  exact (measurable_pi_apply i).comp (comap_measurable _)

theorem restInfo_evaluation (hd : Disjoint (Ioo (s:ℝ) t) (Ioo (stepStart i) (stepEnd i))) :
    Measurable[restInfo s t] (fun X : RationalField => X i) :=
  fun B hB => MeasurableSpace.measurableSet_generateFrom ⟨i,hd,B,hB,rfl⟩

theorem restInfo_restriction (hd : Disjoint (Ioo (s:ℝ) t) (Ioo u v)) :
    Measurable[restInfo s t] (restrictRational u v) := by
  let : MeasurableSpace RationalField := restInfo s t
  refine Measurable.of_eval fun i => ?_
  by_cases h : u ≤ stepStart i ∧ stepEnd i ≤ v
  · simp_rw [restrictRational_eq h.1 h.2]
    exact restInfo_evaluation (hd.mono_right (Ioo_subset_Ioo h.1 h.2))
  simp_rw [restrictRational_zero h]
  exact measurable_const

theorem restInfo_action (hd : Disjoint (Ioo (s:ℝ) t) (Ioo (a:ℝ) b)) :
    VisibleAction (restInfo s t) E a b := by
  intro B H hH K hK hk c
  rw [← actionHit_restrict (a:=(a:ℝ)) (b:=(b:ℝ)) le_rfl le_rfl K c]
  exact restInfo_restriction hd (actionHit_measurable hK _ _ _ _)

end FPP3
