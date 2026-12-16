module

public import FPP3.Directed.SlabValues
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Independence for slabs with real boundaries
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

def IndependentSlabs (ν : ProbabilityMeasure RealField) : Prop :=
  ∀ (I : Type) [Fintype I] (α β : I → ℝ),
    Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i)) →
      iIndepFun (fun i => slabValues (α i) (β i)) (ν : Measure RealField)

theorem rational_slabs (ν : ProbabilityMeasure RealField)
    (h : RationalIndependent (ν.map restrictTimes))
    (I : Type) [Fintype I] (α β : I → ℝ)
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i))) :
    iIndepFun (fun i => restrictRational (α i) (β i) ∘ restrictTimes) (ν : Measure RealField) := by
  let Z (i) := restrictRational (α i) (β i)
  have hz (i) : Measurable (Z i) := (restrictRational_continuous _ _).measurable
  have ht := restrictTimes_continuous.measurable
  have hm : Measurable (fun ω i => Z i ω) := .of_eval hz
  have hh := (h I α β hd).map_fun_eq_pi_map
    (fun i => (hz i).aemeasurable (μ := (ν.map restrictTimes : Measure RationalField)))
  change (Measure.map restrictTimes (ν : Measure RealField)).map (fun ω i => Z i ω) =
    Measure.pi (fun i => ((ν : Measure RealField).map restrictTimes).map (Z i)) at hh
  rw [Measure.map_map hm ht] at hh
  have he (i) := Measure.map_map (μ := (ν : Measure RealField)) (hz i) ht
  simp only [he] at hh
  exact (iIndepFun_iff_map_fun_eq_pi_map
    (fun i => ((hz i).comp ht).aemeasurable (μ := (ν : Measure RealField)))).mpr hh

theorem real_independent (ν : ProbabilityMeasure RealField)
    (h : RationalIndependent (ν.map restrictTimes)) : IndependentSlabs ν := by
  intro I _ α β hd
  refine (iIndepFun_iff _ _ _).mpr ?_
  intro S f hf
  refine (rational_slabs ν h I α β hd).meas_biInter ?_
  intro i hi
  exact (slab_measurable (α i) (β i)).comap_le _ (hf i hi)

end FPP3
