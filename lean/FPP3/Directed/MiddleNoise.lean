module

public import FPP3.Directed.ShiftSheet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Stationarity of the random potential at an intermediate time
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

abbrev SitePotential := C(BraidSpace,ℝ)

noncomputable def movePotential (v : BraidSpace) (F : SitePotential) : SitePotential :=
  F.comp ⟨fun z => z+v,continuous_id.add continuous_const⟩

theorem movePotential_measurable (v : BraidSpace) : Measurable (movePotential v) :=
  ContinuousMap.measurable_iff_eval.mpr fun _ => (continuous_eval_const _).measurable

def StationaryPotential (P : Measure SitePotential) : Prop :=
  ∀ v, MeasurePreserving (movePotential v) P P

noncomputable def middleNoise (x y : BraidSpace) (Z : BraidSlice × BraidSlice) : SitePotential :=
  ⟨fun z => Z.1 (x,z) + Z.2 (z,y),
    (Z.1.continuous.comp (continuous_const.prodMk continuous_id)).add
      (Z.2.continuous.comp (continuous_id.prodMk continuous_const))⟩

theorem middleNoise_measurable (x y : BraidSpace) : Measurable (middleNoise x y) :=
  ContinuousMap.measurable_iff_eval.mpr fun z =>
    ((continuous_eval_const (x,z)).measurable.comp measurable_fst).add
      ((continuous_eval_const (z,y)).measurable.comp measurable_snd)

noncomputable def splitNoise (hs : s < t) (ht : t < u) (x y : BraidSpace)
    (X : RealField) : SitePotential :=
  middleNoise x y (noiseSheet hs X,noiseSheet ht X)

theorem splitNoise_measurable (hs : s < t) (ht : t < u) (x y : BraidSpace) :
    Measurable (splitNoise hs ht x y) :=
  (middleNoise_measurable _ _).comp
    ((noiseSheet_measurable _).prodMk (noiseSheet_measurable _))

theorem DirectedLaw.split_stationary (h : DirectedLaw ν) (hs : s < t) (ht : t < u)
    (x y : BraidSpace) :
    StationaryPotential ((ν : Measure RealField).map (splitNoise hs ht x y)) := by
  let L := (ν : Measure RealField).map (noiseSheet hs)
  let R := (ν : Measure RealField).map (noiseSheet ht)
  let G := fun X => (noiseSheet hs X,noiseSheet ht X)
  have hg : Measurable G := (noiseSheet_measurable _).prodMk (noiseSheet_measurable _)
  have he : (ν : Measure RealField).map G = L.prod R :=
    (h.independent_sheets hs ht).map_prod_eq_prod_map_map
      (noiseSheet_measurable _).aemeasurable (noiseSheet_measurable _).aemeasurable
  change StationaryPotential ((ν : Measure RealField).map (middleNoise x y ∘ G))
  have hm := middleNoise_measurable x y
  rw [← Measure.map_map hm hg,he]
  intro v
  let f := Prod.map (shiftSheet 0 v) (shiftSheet v 0)
  have hf : MeasurePreserving f (L.prod R) (L.prod R) :=
    (h.shift_sheet hs 0 v).prod (h.shift_sheet ht v 0)
  have hh : movePotential v ∘ middleNoise x y = middleNoise x y ∘ f := by
    ext Z z
    change Z.1 (x,z+v) + Z.2 (z+v,y) = Z.1 (x+0,z+v) + Z.2 (z+v,y+0)
    rw [add_zero,add_zero]
  refine ⟨movePotential_measurable _,?_⟩
  rw [Measure.map_map (movePotential_measurable _) hm,hh,
    ← Measure.map_map hm hf.measurable,hf.map_eq]

end FPP3
