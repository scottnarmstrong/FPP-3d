module

public import FPP3.Braids.RecordModel
public import FPP3.Braids.ContinuumPairs
public import FPP3.Braids.ContinuumAssociation
public import FPP3.Braids.SpatialIndependence
public import FPP3.Braids.SpatialMixing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Directed laws at records of a small fixed power
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}

def SlowBase (ν : ProbabilityMeasure RationalField) (ρ : ℝ) : Prop :=
  ScaledModel ν ρ ∧ RationalNormalized ν ∧ RationalSpatialIndependence ν ∧
  RationalPairComparison ν ∧ RationalAssociated ν ∧ RationalMixing ν

def SlowLaw (ν : ProbabilityMeasure RationalField) (ρ : ℝ) : Prop :=
  SlowBase ν ρ ∧ ∀ i : RationalStep, 1 ≤ stepSize i →
    IsOs (ν : Measure RationalField) 1 (2 * (stepSize i)^((50:ℝ)/1099))
      (fun X => |rationalOrigin i X|)

theorem SlowLaw.base (h : SlowLaw ν ρ) : SlowBase ν ρ := h.1

theorem SlowLaw.future (h : SlowLaw ν ρ) (i : RationalStep) (hi : 1 ≤ stepSize i) :
    IsOs (ν : Measure RationalField) 1 (2 * (stepSize i)^((50:ℝ)/1099))
      (fun X => |rationalOrigin i X|) := h.2 i hi

theorem SlowBase.scaled (h : SlowBase ν ρ) :
    ScaledModel ν ρ := h.1

theorem SlowBase.normalized (h : SlowBase ν ρ) :
    RationalNormalized ν := h.2.1

theorem SlowBase.spatial (h : SlowBase ν ρ) :
    RationalSpatialIndependence ν := h.2.2.1

theorem SlowBase.pairs (h : SlowBase ν ρ) :
    RationalPairComparison ν := h.2.2.2.1

theorem SlowBase.associated (h : SlowBase ν ρ) :
    RationalAssociated ν := h.2.2.2.2.1

theorem SlowBase.mixing (h : SlowBase ν ρ) :
    RationalMixing ν := h.2.2.2.2.2

theorem SlowBase.regular (h : SlowBase ν ρ) :
    ∀ᵐ X ∂(ν : Measure RationalField), RegularField X := h.1.1

theorem SlowBase.stationary (h : SlowBase ν ρ) :
    RationalStationary ν := h.1.2.1

theorem SlowBase.shear (h : SlowBase ν ρ) :
    RationalShearInvariant ν := h.1.2.2.1

theorem SlowBase.independent (h : SlowBase ν ρ) :
    RationalIndependent ν := h.1.2.2.2.1

theorem SlowBase.pressure (h : SlowBase ν ρ) :
    RationalPressure ν := h.1.2.2.2.2.1

theorem SlowBase.moments (h : SlowBase ν ρ) :
    OriginMoments ν := h.1.2.2.2.2.2.1

theorem SlowBase.mean (h : SlowBase ν ρ) :
    ∀ i, 0 ≤ ∫ X, rationalOrigin i X ∂(ν : Measure RationalField) := h.1.2.2.2.2.2.2.1

theorem SlowBase.past (h : SlowBase ν ρ) :
    ∀ i, stepSize i ≤ 1 →
    IsOs (ν : Measure RationalField) 1 ((stepSize i)^ρ) (fun X => |rationalOrigin i X|) := h.1.2.2.2.2.2.2.2

theorem SlowLaw.scaled (h : SlowLaw ν ρ) :
    ScaledModel ν ρ := h.1.1

theorem SlowLaw.normalized (h : SlowLaw ν ρ) :
    RationalNormalized ν := h.1.2.1

theorem SlowLaw.spatial (h : SlowLaw ν ρ) :
    RationalSpatialIndependence ν := h.1.2.2.1

theorem SlowLaw.pairs (h : SlowLaw ν ρ) :
    RationalPairComparison ν := h.1.2.2.2.1

theorem SlowLaw.associated (h : SlowLaw ν ρ) :
    RationalAssociated ν := h.1.2.2.2.2.1

theorem SlowLaw.mixing (h : SlowLaw ν ρ) :
    RationalMixing ν := h.1.2.2.2.2.2

theorem SlowLaw.regular (h : SlowLaw ν ρ) :
    ∀ᵐ X ∂(ν : Measure RationalField), RegularField X := h.1.1.1

theorem SlowLaw.stationary (h : SlowLaw ν ρ) :
    RationalStationary ν := h.1.1.2.1

theorem SlowLaw.shear (h : SlowLaw ν ρ) :
    RationalShearInvariant ν := h.1.1.2.2.1

theorem SlowLaw.independent (h : SlowLaw ν ρ) :
    RationalIndependent ν := h.1.1.2.2.2.1

theorem SlowLaw.pressure (h : SlowLaw ν ρ) :
    RationalPressure ν := h.1.1.2.2.2.2.1

theorem SlowLaw.moments (h : SlowLaw ν ρ) :
    OriginMoments ν := h.1.1.2.2.2.2.2.1

theorem SlowLaw.mean (h : SlowLaw ν ρ) :
    ∀ i, 0 ≤ ∫ X, rationalOrigin i X ∂(ν : Measure RationalField) := h.1.1.2.2.2.2.2.2.1

theorem SlowLaw.past (h : SlowLaw ν ρ) :
    ∀ i, stepSize i ≤ 1 →
    IsOs (ν : Measure RationalField) 1 ((stepSize i)^ρ) (fun X => |rationalOrigin i X|) := h.1.1.2.2.2.2.2.2.2

theorem SlowBase.composes (h : SlowBase ν ρ) :
    ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X :=
  h.regular.mono fun _ hX => hX.1

theorem SlowLaw.composes (h : SlowLaw ν ρ) :
    ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X :=
  h.base.composes

theorem SlowBase.unit (h : SlowBase ν ρ) :
    (∫ X, exp |rationalOrigin unitStep X| ∂(ν : Measure RationalField)) = 2 :=
  h.normalized.2.2.2

theorem SlowLaw.unit (h : SlowLaw ν ρ) :
    (∫ X, exp |rationalOrigin unitStep X| ∂(ν : Measure RationalField)) = 2 :=
  h.base.unit

theorem SlowBase.record (h : SlowBase ν ρ) : RecordModel ν ρ := by
  refine ⟨h.scaled,h.unit.symm.le.trans (integral_mono h.normalized.2.2.1
    (h.moments.integrable unitStep (by norm_num : (0:ℝ)<2)) ?_)⟩
  intro X
  exact exp_le_exp.mpr (le_mul_of_one_le_left (abs_nonneg _) (by norm_num : (1:ℝ) ≤ 2))

theorem SlowLaw.record (h : SlowLaw ν ρ) : RecordModel ν ρ :=
  h.base.record

end FPP3
