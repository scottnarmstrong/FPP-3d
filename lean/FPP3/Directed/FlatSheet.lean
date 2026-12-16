module

public import FPP3.Directed.SheetBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# An equality of mean costs would flatten each of the two sheets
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

def FlatSheet (ν : ProbabilityMeasure RealField) (hs : 0 < s) : Prop :=
  ∀ᵐ X ∂(ν : Measure RealField), ∀ x y, pointNoise hs x y X = realOrigin hs X

theorem DirectedLaw.equality_flat (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hs : 0 < s) (ht : 0 < t)
    (hm : fieldBias ν hs + fieldBias ν ht ≤ fieldBias ν (add_pos hs ht)) : FlatSheet ν hs := by
  have hm' : fieldBias ν ht + fieldBias ν hs ≤ fieldBias ν (add_pos ht hs) := by
    have he : fieldBias ν (add_pos ht hs) = fieldBias ν (add_pos hs ht) := by
      congr 1
      exact add_comm t s
    rwa [he,add_comm]
  let P := (ν : Measure RealField).map (noiseSheet hs)
  have he (v w : BraidSpace) : MeasurableSet
      {Z : BraidSlice | Z (0,0) - Z (v,w) ≤ splitRate s t * (‖v‖^2 + ‖w‖^2)} :=
    (isClosed_le ((continuous_eval_const _).sub (continuous_eval_const _))
      continuous_const).measurableSet
  have hs' := (noiseSheet_measurable hs).aemeasurable (μ := (ν : Measure RealField))
  have hl (v) : ∀ᵐ Z ∂P, Z (0,0) - Z (v,0) ≤ splitRate s t * ‖v‖^2 := by
    have hv := (h.quadratic_increments hp ht hs hm' v).2
    rw [show splitRate t s = splitRate s t by unfold splitRate; rw [add_comm]] at hv
    have hi := he v 0
    rw [norm_zero,zero_pow (by decide : 2 ≠ 0),add_zero] at hi
    exact (ae_map_iff hs' hi).mpr hv
  have hr (w) : ∀ᵐ Z ∂P, Z (0,0) - Z (0,w) ≤ splitRate s t * ‖w‖^2 := by
    have hw := (h.quadratic_increments hp hs ht hm w).1
    have hi := he 0 w
    rw [norm_zero,zero_pow (by decide : 2 ≠ 0),zero_add] at hi
    exact (ae_map_iff hs' hi).mpr hw
  have hb : SheetBound P (splitRate s t) := by
    intro x y v w
    filter_upwards [(h.shift_sheet hs x y).quasiMeasurePreserving.ae (hl v),
      (h.shift_sheet hs (x+v) y).quasiMeasurePreserving.ae (hr w)] with Z hz hz'
    change Z (0+x,0+y) - Z (v+x,0+y) ≤ _ at hz
    change Z (0+(x+v),0+y) - Z (0+(x+v),w+y) ≤ _ at hz'
    simp only [zero_add,add_comm v x,add_comm w y] at hz hz'
    linarith only [hz,hz']
  filter_upwards [ae_of_ae_map hs' hb.is_flat] with X hx x y
  rw [← pointNoise_zero hs]
  exact hx (x,y)

end FPP3
