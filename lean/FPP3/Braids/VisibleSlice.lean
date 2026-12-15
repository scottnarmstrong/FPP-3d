module

public import FPP3.Braids.FieldView
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reconstructing a slice from adjacent ones on composing fields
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


def VisibleSlice (F : MeasurableSpace RationalField) (a b : ℚ) (hab : a < b) :=
  Measurable[F] (fun X : RationalField => X (rationalStep a b hab))

theorem compose_infimum (hX : RationalComposes X) (ha : a < l) (hb : l < b)
    (x y : BraidSpace) :
    X (rationalStep a b (ha.trans hb)) (x,y) =
      ⨅ z : BraidSpace, X (rationalStep a l ha) (x,z) + X (rationalStep l b hb) (z,y) := by
  obtain ⟨hl,z,he⟩ := hX a l b ha hb x y
  refine le_antisymm (le_ciInf hl) ((ciInf_le ?_ z).trans_eq he.symm)
  exact ⟨_,by rintro _ ⟨v,rfl⟩; exact hl v⟩

theorem VisibleSlice.join {ha : a < l} {hb : l < b}
    (hl : VisibleSlice (fieldView F) a l ha) (hr : VisibleSlice (fieldView F) l b hb) :
    VisibleSlice (fieldView F) a b (ha.trans hb) := by
  let : MeasurableSpace RationalField := fieldView F
  refine ContinuousMap.measurable_iff_eval.mpr ?_
  rintro ⟨x,y⟩
  let S := Set.range (denseSeq BraidSpace)
  let : Countable S := (Set.countable_range (denseSeq BraidSpace)).to_subtype
  have hd : Dense S := denseRange_denseSeq BraidSpace
  let g (X : RationalField) (z : BraidSpace) :=
    X (rationalStep a l ha) (x,z) + X (rationalStep l b hb) (z,y)
  have hc (X : RationalField) : Continuous (g X) := by
    exact ((X _).continuous.comp (continuous_const.prodMk continuous_id)).add
      ((X _).continuous.comp (continuous_id.prodMk continuous_const))
  have hm : Measurable[fieldView F] (fun X => ⨅ z : S, g X z) :=
    Measurable.iInf fun z =>
      (ContinuousMap.measurable_iff_eval.mp hl (x,z.val)).add
        (ContinuousMap.measurable_iff_eval.mp hr (z.val,y))
  intro B hB
  refine fieldView_congr (hm hB) ?_
  intro X hX
  rw [mem_preimage,mem_preimage]
  have he := (compose_infimum hX ha hb x y).trans (hd.ciInf' (hc X)).symm
  exact iff_of_eq (congrArg (fun t => t ∈ B) he)

end FPP3
