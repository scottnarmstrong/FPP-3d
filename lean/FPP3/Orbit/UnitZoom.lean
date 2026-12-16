module

public import FPP3.Orbit.UnitSheet
public import FPP3.Orbit.SavingOrbit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Compatibility of the normalized sheet with changes of time scale
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- A change of fluctuation units in the full field disappears when
the new sheet is measured in units of its own mean saving. -/
theorem offset_zoom (ht : 0 < t) (w b a : ℝ) (X : RealField) :
    offsetSheet zero_lt_one w b (zoomField ht a X) =
      offsetSheet ht (√(t*a)*w) (a*b) X := by
  ext ⟨x,y⟩
  simp only [offsetSheet_apply,realCost_apply _ zero_lt_one,zoomField_apply,
    realCost_apply X ht,mul_zero,mul_one,smul_smul,smul_zero]
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

theorem unit_zoom (ν : ProbabilityMeasure RealField) (ht : 0 < t)
    (hp : 0 < fieldFluctuation ν ht) :
    unitSheet (zoomLaw ν ht) zero_lt_one = unitSheet ν ht := by
  have he : savingUnit (zoomLaw ν ht) 1 = savingUnit ν t / fieldFluctuation ν ht := by
    simpa only [savingUnit,mul_one] using zoom_saving ν ht zero_lt_one
  rw [unitSheet,he,one_mul,offsetLaw,zoomLaw,ProbabilityMeasure.toMeasure_map,
    Measure.map_map (offsetSheet_measurable _ _ _) (zoomField_continuous _ _).measurable,
    unitSheet,offsetLaw]
  apply congrArg (Measure.map · (ν : Measure RealField))
  funext X
  rw [Function.comp_apply,offset_zoom,mul_div_cancel₀ _ hp.ne',
    ← Real.sqrt_mul (mul_pos ht hp).le,mul_assoc,mul_div_cancel₀ _ hp.ne']

/-- Forget everything except one centered, normalized sheet. -/
noncomputable def sheetState (ν : ProbabilityMeasure RealField) : Measure BraidSlice :=
  unitSheet ν zero_lt_one

theorem DirectedLaw.sheet_step (hν : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (hb : 0 < savingUnit ν 1) :
    sheetSaving (sheetState ν) = 1 ∧ fourSheetRatio (sheetState ν) = savingRatio ν 2 ∧
    doubleSheet (sheetState ν) = sheetState (zoomTwo ν) := by
  obtain ⟨h₁,h₂⟩ := hν.unit_saving hp zero_lt_one hb
  refine ⟨h₁,?_,?_⟩
  · rw [sheetState,h₂,one_add_one_eq_two]
    rfl
  change doubleSheet (unitSheet ν zero_lt_one) =
    unitSheet (zoomLaw ν (by norm_num : (0:ℝ) < 2)) zero_lt_one
  rw [hν.double_sheet hp zero_lt_one hb,
    unit_zoom ν (by norm_num : (0:ℝ) < 2) (hp.2 _ (by norm_num)).1]
  congr 1
  norm_num

end FPP3
