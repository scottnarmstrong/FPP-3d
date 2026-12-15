module

public import FPP3.Braids.CoerciveField
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A measurable free-endpoint value defined by the spatial infimum
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

noncomputable def flatPrice (i : RationalStep) (X : RationalField) (x : BraidSpace) : ℝ :=
  ⨅ y, X i (x,y)

theorem flatPrice_measurable (i : RationalStep) :
    Measurable (fun z : RationalField × BraidSpace => flatPrice i z.1 z.2) := by
  let S := Set.range (denseSeq BraidSpace)
  let : Countable S := (Set.countable_range (denseSeq BraidSpace)).to_subtype
  have hd : Dense S := denseRange_denseSeq BraidSpace
  have he (z : RationalField × BraidSpace) :
      flatPrice i z.1 z.2 = ⨅ y : S, z.1 i (z.2,y) :=
    (hd.ciInf' (f := fun y => z.1 i (z.2,y))
      ((z.1 i).continuous.comp (continuous_const.prodMk continuous_id))).symm
  simp_rw [he]
  refine Measurable.iInf (fun y => ?_)
  exact ((continuous_rational_move i).comp
    (continuous_fst.prodMk (continuous_snd.prodMk continuous_const))).measurable

theorem flatPrice_measurable_at (i : RationalStep) (x : BraidSpace) :
    Measurable (fun X => flatPrice i X x) :=
  (flatPrice_measurable i).comp (measurable_id.prodMk measurable_const)

end FPP3
