module

public import FPP3.Directed.Restriction
public import FPP3.Braids.LimitStationarity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Stationarity under real time and space translations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

noncomputable def translateChord (s : ℝ) (v : BraidSpace) : C(RealChord,RealChord) :=
  ⟨fun z => ⟨((z.val.1.1 + s,z.val.1.2 + v),(z.val.2.1 + s,z.val.2.2 + v)),
    add_lt_add_left z.property s⟩,
    (((continuous_subtype_val.fst.fst.add continuous_const).prodMk
      (continuous_subtype_val.fst.snd.add continuous_const)).prodMk
      ((continuous_subtype_val.snd.fst.add continuous_const).prodMk
        (continuous_subtype_val.snd.snd.add continuous_const))).subtype_mk _⟩

noncomputable def translateReal (s : ℝ) (v : BraidSpace) (X : RealField) : RealField :=
  X.comp (translateChord s v)

theorem translateReal_continuous (s : ℝ) (v : BraidSpace) : Continuous (translateReal s v) :=
  ContinuousMap.continuous_precomp _

theorem translateReal_time (v : BraidSpace) (X : RealField) :
    Continuous (fun s => translateReal s v X) := by
  let f : C(ℝ × RealChord,ℝ) :=
    ⟨fun z => X (translateChord z.1 v z.2),X.continuous.comp (by
      let g : ℝ × RealChord → TimePoint × TimePoint := fun z => z.2.val
      have hg : Continuous g := continuous_subtype_val.comp continuous_snd
      exact (((hg.fst.fst.add continuous_fst).prodMk
        (hg.fst.snd.add continuous_const)).prodMk
        ((hg.snd.fst.add continuous_fst).prodMk
          (hg.snd.snd.add continuous_const))).subtype_mk _)⟩
  exact f.curry.continuous

theorem real_stationary_rational (ν : ProbabilityMeasure RealField)
    (h : RationalStationary (ν.map restrictTimes)) (l : ℚ) (v : BraidSpace) :
    MeasurePreserving (translateReal l v) (ν : Measure RealField) (ν : Measure RealField) := by
  apply preserves_of_restriction (translateReal_continuous _ _).measurable (h l v)
  intro X
  ext i z
  change X (translateChord l v (rationalChord i z)) =
    X (rationalChord (translateStep l i) (translatePair v z))
  apply congrArg X
  apply Subtype.ext
  change ((stepStart i + l,z.1+v),(stepEnd i + l,z.2+v)) =
    ((stepStart (translateStep l i),z.1+v),(stepEnd (translateStep l i),z.2+v))
  rw [translateStep_start,translateStep_end]

theorem real_stationary (ν : ProbabilityMeasure RealField)
    (h : RationalStationary (ν.map restrictTimes)) (s : ℝ) (v : BraidSpace) :
    MeasurePreserving (translateReal s v) (ν : Measure RealField) (ν : Measure RealField) := by
  obtain ⟨l,hl⟩ := rational_times s
  have hh (j) := real_stationary_rational ν h (l j) v
  have hm := (translateReal_continuous s v).measurable
  have hc := tendstoInDistribution_of_ae_tendsto
    (fun j => (hh j).measurable.aemeasurable (μ := (ν : Measure RealField)))
    hm.aemeasurable (ae_of_all _ fun X => ((translateReal_time v X).tendsto s).comp hl)
  have he := hc.tendsto.congr (f₂ := fun _ => ν) (fun j => Subtype.ext (hh j).map_eq)
  have hq := tendsto_nhds_unique he (tendsto_const_nhds (x := ν))
  exact ⟨hm,congrArg (fun Q : ProbabilityMeasure RealField => (Q : Measure RealField)) hq⟩

end FPP3
