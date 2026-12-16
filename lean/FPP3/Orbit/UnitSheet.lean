module

public import FPP3.Orbit.SheetSaving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# An autonomous doubling rule for centered endpoint costs
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- The expected midpoint saving in the unscaled limit. -/
noncomputable def savingUnit (ν : ProbabilityMeasure RealField) (t : ℝ) : ℝ :=
  midpointSaving (limitBias ν) t

/-- At time t use b = b(t) as the cost unit and √(t b) as the transverse
unit. The charge at the origin has been subtracted in each realization. -/
noncomputable def unitSheet (ν : ProbabilityMeasure RealField) (ht : 0 < t) :
    Measure BraidSlice :=
  offsetLaw ν ht (√(t*savingUnit ν t)) (savingUnit ν t)

/-- Join independent sheets, then restore unit expected saving. The
multiplier is determined by the input law alone. -/
noncomputable def doubleSheet (Q : Measure BraidSlice) : Measure BraidSlice :=
  (joinedLaw Q).map (scaleSheet (√(2*fourSheetRatio Q)) (fourSheetRatio Q))

theorem DirectedLaw.unit_saving (hν : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (ht : 0 < t) (hb : 0 < savingUnit ν t) :
    sheetSaving (unitSheet ν ht) = 1 ∧
    fourSheetRatio (unitSheet ν ht) = savingUnit ν (t+t) / savingUnit ν t := by
  have hw := Real.sqrt_pos.mpr (mul_pos ht hb)
  unfold unitSheet
  rw [hν.saving_sheet hp ht hw hb,hν.four_sheet hp ht hw hb]
  exact ⟨div_self hb.ne',rfl⟩

theorem scale_offsetLaw (ν : ProbabilityMeasure RealField) (ht : 0 < t) (w b v a : ℝ) :
    (offsetLaw ν ht w b).map (scaleSheet v a) = offsetLaw ν ht (w*v) (b*a) := by
  rw [offsetLaw,Measure.map_map (scaleSheet_measurable _ _) (offsetSheet_measurable _ _ _)]
  exact congrArg (Measure.map · (ν : Measure RealField)) (funext (scale_offsetSheet ht w b v a))

theorem DirectedLaw.double_sheet (hν : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (ht : 0 < t) (hb : 0 < savingUnit ν t) :
    doubleSheet (unitSheet ν ht) = unitSheet ν (add_pos ht ht) := by
  have hw := Real.sqrt_pos.mpr (mul_pos ht hb)
  rw [doubleSheet,(hν.unit_saving hp ht hb).2,unitSheet,unitSheet,hν.join_law ht hw hb,
    scale_offsetLaw,mul_div_cancel₀ _ hb.ne',← Real.sqrt_mul (mul_pos ht hb).le]
  have he : t*savingUnit ν t * (2*(savingUnit ν (t+t)/savingUnit ν t)) =
      (t+t)*savingUnit ν (t+t) := by
    field_simp
    ring
  rw [he]

end FPP3
