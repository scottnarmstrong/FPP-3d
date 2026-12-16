module

public import FPP3.Orbit.JoinSheets
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Unit changes and subtraction at the origin for the cost sheet
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- The input includes the kinetic energy. Subtract the cost of the
reference trip, evaluate at spatial scale w and divide by b. -/
noncomputable def scaleSheet (w b : ℝ) (S : BraidSlice) : BraidSlice :=
  ⟨fun p => (S (w • p.1,w • p.2) - S (0,0)) / b,
    by fun_prop⟩

theorem scaleSheet_measurable (w b : ℝ) : Measurable (scaleSheet w b) :=
  ContinuousMap.measurable_iff_eval.mpr fun p =>
    ((continuous_eval_const (w • p.1,w • p.2)).measurable.sub
      (continuous_eval_const (0,0)).measurable).div_const b

noncomputable def addKinetic (t : ℝ) (S : BraidSlice) : BraidSlice :=
  S + ⟨fun p => kinetic t p.1 p.2,by unfold kinetic; fun_prop⟩

theorem addKinetic_measurable (t : ℝ) : Measurable (addKinetic t) :=
  measurable_id.add measurable_const

noncomputable def offsetSheet (hs : s < t) (w b : ℝ) (X : RealField) : BraidSlice :=
  scaleSheet w b (addKinetic (t-s) (noiseSheet hs X))

theorem offsetSheet_measurable (hs : s < t) (w b : ℝ) : Measurable (offsetSheet hs w b) :=
  (scaleSheet_measurable w b).comp
    ((addKinetic_measurable _).comp (noiseSheet_measurable hs))

theorem offsetSheet_apply (hs : s < t) (w b : ℝ) (X : RealField) (x y : BraidSpace) :
    offsetSheet hs w b X (x,y) =
      (realCost X s t (w • x) (w • y) - realCost X s t 0 0) / b := by
  change (noiseSheet hs X (w • x,w • y) + kinetic (t-s) (w • x) (w • y) -
    (noiseSheet hs X (0,0) + kinetic (t-s) 0 0)) / b = _
  rw [noiseSheet_apply,noiseSheet_apply,sub_add_cancel,sub_add_cancel]

theorem scale_offsetSheet (hs : s < t) (w b v a : ℝ) (X : RealField) :
    scaleSheet v a (offsetSheet hs w b X) = offsetSheet hs (w*v) (b*a) X := by
  ext ⟨x,y⟩
  change (offsetSheet hs w b X (v • x,v • y) - offsetSheet hs w b X (0,0))/a = _
  rw [offsetSheet_apply,offsetSheet_apply,offsetSheet_apply,smul_smul,smul_smul,smul_zero,
    sub_self,zero_div,sub_zero]
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

end FPP3
