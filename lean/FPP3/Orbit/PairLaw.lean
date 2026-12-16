module

public import FPP3.Orbit.PairCompose
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Joining independent samples of a single sheet law
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

noncomputable def offsetLaw (ν : ProbabilityMeasure RealField) (ht : 0 < t) (w b : ℝ) :
    Measure BraidSlice :=
  (ν : Measure RealField).map (offsetSheet ht w b)

noncomputable def joinedLaw (Q : Measure BraidSlice) : Measure BraidSlice :=
  (Q.prod Q).map joinSheets

theorem shift_offsetSheet (ht : 0 < t) (w b : ℝ) :
    offsetSheet (lt_add_of_pos_right t ht) w b = offsetSheet ht w b ∘ translateReal t 0 := by
  funext X
  ext ⟨x,y⟩
  rw [Function.comp_apply,offsetSheet_apply,offsetSheet_apply]
  simp only [realCost_apply _ (lt_add_of_pos_right t ht),realCost_apply _ ht,translateReal,
    ContinuousMap.comp_apply,translateChord,ContinuousMap.coe_mk,zero_add,add_zero]

theorem DirectedLaw.pair_law (hν : DirectedLaw ν) (ht : 0 < t) (w b : ℝ) :
    (ν : Measure RealField).map (sheetPair ht w b) =
      (offsetLaw ν ht w b).prod (offsetLaw ν ht w b) := by
  have ht' := lt_add_of_pos_right t ht
  have hi : IndepFun (offsetSheet ht w b) (offsetSheet ht' w b) (ν : Measure RealField) :=
    (hν.independent_sheets ht ht').comp
      ((scaleSheet_measurable w b).comp (addKinetic_measurable _))
      ((scaleSheet_measurable w b).comp (addKinetic_measurable _))
  have he := hi.map_prod_eq_prod_map_map (offsetSheet_measurable _ _ _).aemeasurable
    (offsetSheet_measurable _ _ _).aemeasurable
  have hs := hν.stationary t 0
  have hh : (ν : Measure RealField).map (offsetSheet ht' w b) = offsetLaw ν ht w b := by
    rw [shift_offsetSheet,← Measure.map_map (offsetSheet_measurable _ _ _) hs.measurable,
      hs.map_eq]
    rfl
  rw [hh] at he
  exact he

theorem DirectedLaw.join_law (hν : DirectedLaw ν) (ht : 0 < t) (hw : 0 < w) (hb : 0 < b) :
    joinedLaw (offsetLaw ν ht w b) = offsetLaw ν (add_pos ht ht) w b := by
  rw [joinedLaw,← hν.pair_law,Measure.map_map joinSheets_measurable
    (sheetPair_measurable _ _ _)]
  exact Measure.map_congr (hν.regular.mono fun _ hx => joinSheets_pair ht hw hb hx.1)

end FPP3
