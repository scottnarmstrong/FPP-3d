module

public import FPP3.Orbit.BestExpected
public import FPP3.Directed.PointMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A two-slab test with a finite set of joining points
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

noncomputable def throughZero (t : ℝ) (X : RealField) : ℝ :=
  realCost X 0 t 0 0 + realCost X t (t+t) 0 0

noncomputable def twoTest (t : ℝ) (z : BraidSpace) (X : RealField) : ℝ :=
  throughZero t X - (realCost X 0 t 0 z + realCost X t (t+t) z 0)

noncomputable def twoSaving (t : ℝ) (X : RealField) : ℝ :=
  throughZero t X - realCost X 0 (t+t) 0 0

theorem cost_eval (hs : s < t) (x y : BraidSpace) :
    Continuous (fun X => realCost X s t x y) := by
  simp only [realCost_apply _ hs]
  exact continuous_eval_const _

theorem through_continuous (ht : 0 < t) : Continuous (throughZero t) :=
  (cost_eval ht 0 0).add (cost_eval (lt_add_of_pos_right _ ht) 0 0)

theorem twoTest_continuous (ht : 0 < t) (z : BraidSpace) : Continuous (twoTest t z) :=
  (through_continuous ht).sub
    ((cost_eval ht 0 z).add (cost_eval (lt_add_of_pos_right _ ht) z 0))

theorem twoTest_sites (ht : 0 < t) (X : RealField) : Continuous fun z => twoTest t z X :=
  continuous_const.sub
    (((realCost_continuous X ht).comp (continuous_const.prodMk continuous_id)).add
      ((realCost_continuous X (lt_add_of_pos_right t ht)).comp
        (continuous_id.prodMk continuous_const)))

theorem twoTest_best (ht : 0 < t) (hc : CostComposes (realCost X)) :
    0 ≤ twoSaving t X ∧ (∀ z, twoTest t z X ≤ twoSaving t X) ∧
      ∃ z, twoTest t z X = twoSaving t X := by
  obtain ⟨hl,z,hz⟩ := hc 0 t (t+t) ht (lt_add_of_pos_right _ ht) 0 0
  exact ⟨sub_nonneg.mpr (hl 0),fun y => sub_le_sub_left (hl y) _,
    z,congrArg (throughZero t X - ·) hz.symm⟩

theorem DirectedLaw.raw_mean (hν : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (hs : s < t) :
    Integrable (fun X => realCost X s t 0 0) (ν : Measure RealField) ∧
    (∫ X, realCost X s t 0 0 ∂(ν : Measure RealField)) = limitBias ν (t-s) := by
  rw [limitBias,dite_eq_left (sub_pos.mpr hs)]
  have he : pointNoise hs 0 0 = fun X => realCost X s t 0 0 := by
    funext X
    simp only [pointNoise,noiseSheet_apply,kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),
      zero_div,sub_zero]
  simpa only [he] using hν.point_mean hp hs 0 0

theorem DirectedLaw.two_mean (hν : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) (ht : 0 < t) :
    Integrable (twoSaving t) (ν : Measure RealField) ∧
    (∫ X, twoSaving t X ∂(ν : Measure RealField)) = midpointSaving (limitBias ν) t := by
  obtain ⟨hi,he⟩ := hν.raw_mean hp ht
  obtain ⟨hi',he'⟩ := hν.raw_mean hp (lt_add_of_pos_right t ht)
  obtain ⟨hi'',he''⟩ := hν.raw_mean hp (add_pos ht ht)
  have ih : Integrable (throughZero t) (ν : Measure RealField) := hi.add hi'
  refine ⟨ih.sub hi'',?_⟩
  rw [show (∫ X, twoSaving t X ∂(ν : Measure RealField)) =
    (∫ X, throughZero t X - realCost X 0 (t+t) 0 0 ∂(ν : Measure RealField)) from rfl,
    integral_sub ih hi'',he'']
  unfold throughZero
  rw [integral_add hi hi',he,he',add_sub_cancel_right,sub_zero,sub_zero]
  rfl

end FPP3
