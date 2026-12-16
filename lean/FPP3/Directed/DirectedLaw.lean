module

public import FPP3.Directed.RealStationary
public import FPP3.Directed.RealShear
public import FPP3.Directed.RealAssociation
public import FPP3.Directed.SlabIndependence
public import FPP3.Directed.RegularLimits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Real-time structure of every subsequential limit
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

/-- This records the properties shared by all subsequential laws. No
self-similarity of an individual law is assumed. -/
structure DirectedLaw (ν : ProbabilityMeasure RealField) : Prop where
  regular : ∀ᵐ X ∂(ν : Measure RealField), CostComposes (realCost X) ∧
    (∀ a b : ℝ, ∃ K : ℝ, 0 ≤ K ∧ RealEnvelope X a b K) ∧ HasRealGeodesics X
  stationary (s : ℝ) (v : BraidSpace) :
    MeasurePreserving (translateReal s v) (ν : Measure RealField) (ν : Measure RealField)
  shear (v : BraidSpace) :
    MeasurePreserving (shearReal v) (ν : Measure RealField) (ν : Measure RealField)
  independent : IndependentSlabs ν
  associated : AssociatedField ν

theorem SpaceTimeLimits.directed (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hν : IsScalingLimit V ν) : DirectedLaw ν := by
  obtain ⟨_,hs,hh,hi,_,ha⟩ := h.restricted hK hν
  exact ⟨h.geodesics hK hν,real_stationary ν hs,real_shear ν hh,
    real_independent ν hi,real_associated ν ha⟩

end FPP3
