module

public import FPP3.Braids.LoweringRenewal
public import FPP3.Braids.ConditioningSuccess
public import FPP3.Braids.ExteriorRenewal
public import FPP3.Braids.EnvelopeBudget
public import FPP3.Braids.InteriorIndependence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A conditional comparison after replacing the exterior cylinder
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {ν : ProbabilityMeasure RationalField} {R : ProbabilityMeasure (RationalField × RationalField)}
    {A B D : Set RationalField} {δ u v s t : ℝ} {E E₁ E₂ : Set BraidSpace}
attribute [local instance] rational_second_countable rational_borel_space rational_polish


def TypicalField (X : RationalField) : Prop :=
  RegularField X ∧ UnitEnvelope X (unitBudget X)

def ForcingLaw (ν : ProbabilityMeasure RationalField) (s t : ℝ) (E₂ : Set BraidSpace)
    (u v : ℝ) (E : Set BraidSpace) (A B : Set RationalField) (X : RationalField) : Prop :=
  let Q := renewal (ν : Measure RationalField) (exteriorInfo_le s t E₂) X
  ∀ C D, Q.real C ≤ 1/10 → MeasurableSet D →
    (∀ Y Z, Y ∉ C → Z ∉ B → TypicalField Y →
      SameTimeExterior s t X Y → SameSpatialActions E₂ X Y →
      LocalChange A u v E Y Z → TypicalField Z → Z ∈ D) →
    4/5 * (ν : Measure RationalField).real A ≤ Q.real D

theorem LocalLowering.forcingLaw (h : LocalLowering ν A u v E R)
    (hν : MomentLimit ν) (hp : 0 < (ν : Measure RationalField).real A)
    (hm : exteriorInfo s t E₂ ≤ exteriorInfo u v E)
    (hA : MeasurableSet[interiorInfo s t E₁] A)
    (hB : MeasurableSet[interiorInfo s t E₁] B)
    (hb : (ν : Measure RationalField).real B ≤ (ν : Measure RationalField).real A/10)
    (hδ : 0 < δ) (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂) :
    ∀ᵐ X ∂(ν : Measure RationalField), ForcingLaw ν s t E₂ u v E A B X := by
  have hi := interior_independence hν.1.2.2.2.1 hν.1.1.2.2.2.2.2.1 hν.1.2.1
    s t hδ hd hE
  have he := renewal_independent (interiorInfo_le _ _ _) (exteriorInfo_le _ _ _) hi hA
  have hf := renewal_independent (interiorInfo_le _ _ _) (exteriorInfo_le _ _ _) hi hB
  have ha := interiorInfo_le _ _ _ _ hA
  have hu : ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Z ∂(renewal (ν : Measure RationalField) (exteriorInfo_le s t E₂) X),
        TypicalField Z := by
    refine Measure.ae_ae_of_ae_comp ?_
    rw [renewal_stationary]
    exact hν.1.regular.and hν.1.unit_budget
  filter_upwards [he,hf,hu,exterior_renewal hν s t hE,
    h.resample ha ((measureReal_ne_zero_iff).mp hp.ne') hm he] with X he' hf' hu' hx hr
  let Q := renewal (ν : Measure RationalField) (exteriorInfo_le s t E₂) X
  obtain ⟨P,hP,hl,hr',ht⟩ := hr
  have hz : ∀ᵐ Z ∂(Q[|A]), TypicalField Z := ae_iff.mpr (cond_absolutelyContinuous (ae_iff.mp hu'))
  intro C D hc hD hd'
  rw [← he']
  refine successful_conditioning (B:=B) hl hr' ha (he'.symm ▸ hp) hc
    (by rw [he',hf']; exact hb) hD ?_
  filter_upwards [ht,hl.quasiMeasurePreserving.ae (hu'.and hx),
    hr'.quasiMeasurePreserving.ae hz] with z h₁ h₂ h₃
  exact fun h₄ h₅ => hd' _ _ h₄ h₅ h₂.1 h₂.2.2.1 h₂.2.2.2 h₁ h₃

end FPP3
