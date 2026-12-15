module

public import FPP3.Braids.RenewalObservation
public import FPP3.Braids.RenewalSpatial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exterior renewal preserves every outside slice and every exterior action
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


theorem renewal_time (ν : ProbabilityMeasure RationalField) (u v : ℝ) (E : Set BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Y ∂(renewal (ν : Measure RationalField) (exteriorInfo_le u v E) X),
        SameTimeExterior u v X Y := by
  refine nested_ae_all fun i => nested_ae_all fun hd => ?_
  refine renewal_observation (S:=fun X : RationalField => X i) _ _ ?_
  intro A hA
  exact (le_sup_left : MeasurableSpace.generateFrom (outsideEvents u v) ≤ exteriorInfo u v E)
    _ (MeasurableSpace.measurableSet_generateFrom ⟨i,hd,A,hA,rfl⟩)

theorem exterior_renewal (hν : MomentLimit ν) (u v : ℝ) (hE : IsClosed E) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Y ∂(renewal (ν : Measure RationalField) (exteriorInfo_le u v E) X),
        RegularField Y ∧ SameTimeExterior u v X Y ∧ SameSpatialActions E X Y := by
  have he : ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Y ∂(renewal (ν : Measure RationalField) (exteriorInfo_le u v E) X), RegularField Y := by
    refine Measure.ae_ae_of_ae_comp ?_
    rw [renewal_stationary]
    exact hν.1.regular
  filter_upwards [he,renewal_time ν u v E,renewal_spatial ν u v hE] with _ hh ht hs
  exact hh.and (ht.and hs)

theorem mark_renewal (hν : MomentLimit ν) (r : ℚ) (W H : ℝ) (y : MarkCenter) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ᵐ Y ∂(markRenewal ν r W H y X),
      RegularField Y ∧ SameTimeExterior (markStart r y) (markStop r y) X Y ∧
        SameSpatialActions (markOutside W H y) X Y :=
  exterior_renewal hν _ _ isOpen_ball.isClosed_compl

end FPP3
