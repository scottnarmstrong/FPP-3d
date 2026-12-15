module

public import FPP3.Braids.ZeroPath
public import FPP3.Braids.KineticTriangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Doubling a nonnegative correction interval
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}

def nextStep (i : RationalStep) : RationalStep :=
  rationalStep i.val.2 (i.val.2 + (i.val.2 - i.val.1))
    (lt_add_of_pos_right _ (sub_pos.mpr i.property))

def doubleStep (i : RationalStep) : RationalStep :=
  rationalStep i.val.1 (nextStep i).val.2 (i.property.trans (nextStep i).property)

theorem nextStep_eq (i : RationalStep) :
    nextStep i = translateStep (i.val.2-i.val.1) i := by
  apply Subtype.ext
  refine Prod.ext ?_ rfl
  change i.val.2 = i.val.1 + (i.val.2 - i.val.1)
  ring

theorem nextStep_size (i : RationalStep) : stepSize (nextStep i) = stepSize i := by
  rw [nextStep_eq,stepSize,translateStep_start,translateStep_end,stepSize]
  ring

theorem doubleStep_size (i : RationalStep) :
    stepSize (doubleStep i) = stepSize i + stepSize (nextStep i) := by
  change stepEnd (nextStep i) - stepStart i = stepEnd i - stepStart i +
    (stepEnd (nextStep i) - stepEnd i)
  ring

theorem doubleStep_minimum (hc : RationalComposes X) (i : RationalStep)
    (x y : BraidSpace) : ∃ z, X (doubleStep i) (x,y) = X i (x,z) + X (nextStep i) (z,y) :=
  (hc i.val.1 i.val.2 (nextStep i).val.2 i.property (nextStep i).property x y).2

theorem DominatesKinetic.double (hc : RationalComposes X)
    (h : DominatesKinetic X i) (h' : DominatesKinetic X (nextStep i)) :
    DominatesKinetic X (doubleStep i) := by
  intro x y
  obtain ⟨z,hz⟩ := doubleStep_minimum hc i x y
  rw [doubleStep_size,hz]
  exact (kinetic_triangle (stepSize_pos i) (stepSize_pos (nextStep i)) x z y).trans
    (add_le_add (h _ _) (h' _ _))

theorem zeroChord_double (hc : RationalComposes X)
    (h : DominatesKinetic X i) (h' : DominatesKinetic X (nextStep i))
    (hz : ZeroChord (doubleStep i) r X) : ZeroChord i r X ∧ ZeroChord (nextStep i) r X := by
  obtain ⟨x,hx,hx'⟩ := hz
  obtain ⟨z,hz⟩ := doubleStep_minimum hc i x x
  have he : X i (x,z) = 0 := by
    linarith only [h.nonneg (x,z),h'.nonneg (z,x),hz,hx']
  obtain rfl := h.equal he
  exact ⟨⟨x,hx,he⟩,⟨x,hx,by linarith only [hz,hx',he]⟩⟩

end FPP3
