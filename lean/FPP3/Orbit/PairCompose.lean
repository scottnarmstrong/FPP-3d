module

public import FPP3.Orbit.OffsetSheet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Exact composition in arbitrary space and cost units
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

noncomputable def sheetPair (ht : 0 < t) (w b : ℝ) (X : RealField) :
    BraidSlice × BraidSlice :=
  (offsetSheet ht w b X,offsetSheet (lt_add_of_pos_right t ht) w b X)

theorem sheetPair_measurable (ht : 0 < t) (w b : ℝ) : Measurable (sheetPair ht w b) :=
  (offsetSheet_measurable _ _ _).prodMk (offsetSheet_measurable _ _ _)

theorem joinedPrice_pair (ht : 0 < t) (hw : 0 < w) (hb : 0 < b)
    (hc : CostComposes (realCost X)) (x y : BraidSpace) :
    joinedPrice x y (sheetPair ht w b X) =
      (realCost X 0 (t+t) (w • x) (w • y) - realCost X 0 t 0 0 -
        realCost X t (t+t) 0 0) / b := by
  obtain ⟨hl,z,hz⟩ := hc 0 t (t+t) ht (lt_add_of_pos_right _ ht) (w • x) (w • y)
  have he (v : BraidSpace) :
      (sheetPair ht w b X).1 (x,v) + (sheetPair ht w b X).2 (v,y) =
        (realCost X 0 t (w • x) (w • v) + realCost X t (t+t) (w • v) (w • y) -
          realCost X 0 t 0 0 - realCost X t (t+t) 0 0) / b := by
    simp only [sheetPair,offsetSheet_apply]
    ring
  apply joinedPrice_eq
  · intro v
    rw [he]
    apply div_le_div_of_nonneg_right _ hb.le
    linarith only [hl (w • v)]
  use w⁻¹ • z
  rw [he,smul_inv_smul₀ hw.ne',hz]

theorem joinSheets_pair (ht : 0 < t) (hw : 0 < w) (hb : 0 < b)
    (hc : CostComposes (realCost X)) :
    joinSheets (sheetPair ht w b X) = offsetSheet (add_pos ht ht) w b X := by
  apply joinSheets_eq
  intro x y
  rw [joinedPrice_pair ht hw hb hc,joinedPrice_pair ht hw hb hc,offsetSheet_apply,smul_zero]
  ring

end FPP3
