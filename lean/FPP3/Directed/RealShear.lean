module

public import FPP3.Directed.Restriction
public import FPP3.Braids.ShearInvariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Shear invariance on the entire real-time domain
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

noncomputable def shearChord (v : BraidSpace) : C(RealChord,RealChord) :=
  ⟨fun z => ⟨((z.val.1.1,z.val.1.2 + z.val.1.1 • v),
      (z.val.2.1,z.val.2.2 + z.val.2.1 • v)),z.property⟩,
    ((continuous_subtype_val.fst.fst.prodMk
      (continuous_subtype_val.fst.snd.add (continuous_subtype_val.fst.fst.smul continuous_const))).prodMk
      (continuous_subtype_val.snd.fst.prodMk
        (continuous_subtype_val.snd.snd.add
          (continuous_subtype_val.snd.fst.smul continuous_const)))).subtype_mk _⟩

noncomputable def chordKinetic : C(RealChord,ℝ) :=
  ⟨fun z => kinetic (z.val.2.1-z.val.1.1) z.val.1.2 z.val.2.2,
    kinetic_continuous (continuous_subtype_val.snd.fst.sub continuous_subtype_val.fst.fst)
      continuous_subtype_val.fst.snd continuous_subtype_val.snd.snd (fun z => (sub_pos.mpr z.property).ne')⟩

/-- Shear the endpoints in the centered field and restore the kinetic term. -/
noncomputable def shearReal (v : BraidSpace) (X : RealField) : RealField :=
  (X - chordKinetic).comp (shearChord v) + chordKinetic

theorem shearReal_continuous (v : BraidSpace) : Continuous (shearReal v) :=
  ((ContinuousMap.continuous_precomp (shearChord v)).comp
    (continuous_id.sub continuous_const)).add continuous_const

theorem real_shear (ν : ProbabilityMeasure RealField)
    (h : RationalShearInvariant (ν.map restrictTimes)) (v : BraidSpace) :
    MeasurePreserving (shearReal v) (ν : Measure RealField) (ν : Measure RealField) := by
  apply preserves_of_restriction (shearReal_continuous v).measurable (h v)
  intro X
  ext i z
  rfl

end FPP3
