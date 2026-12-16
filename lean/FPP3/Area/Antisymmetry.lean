module

public import FPP3.Area.Reflection
public import FPP3.Area.Tilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Area cancellations at one and two starting points
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

def SquarePlanar (ν : ProbabilityMeasure RealField) (f : RealField → BraidSpace) : Prop :=
  ∀ i, MemLp (fun X => f X i) 2 (ν : Measure RealField)

theorem SquarePlanar.fixed (ν : ProbabilityMeasure RealField) (x : BraidSpace) :
    SquarePlanar ν (fun _ => x) := fun _ => memLp_const _

variable {f g : RealField → BraidSpace}

theorem SquarePlanar.cross (hf : SquarePlanar ν f) (hg : SquarePlanar ν g) :
    Integrable (fun X => planarCross (f X) (g X)) (ν : Measure RealField) :=
  ((hf 0).integrable_mul (hg 1)).sub ((hf 1).integrable_mul (hg 0))

theorem integral_zero_of_area_flip {T : RealField → RealField} {F : RealField → ℝ}
    (hm : MeasurePreserving T (ν : Measure RealField) (ν : Measure RealField))
    (hf : Integrable F (ν : Measure RealField))
    (he : ∀ᵐ X ∂(ν : Measure RealField), F (T X) = -F X) :
    ∫ X, F X ∂(ν : Measure RealField) = 0 := by
  have hh : ∫ X, F X ∂(ν : Measure RealField) = -∫ X, F X ∂(ν : Measure RealField) := calc
    _ = ∫ X, F X ∂(ν : Measure RealField).map T := by rw [hm.map_eq]
    _ = ∫ X, F (T X) ∂(ν : Measure RealField) :=
      integral_map hm.measurable.aemeasurable (by rw [hm.map_eq]; exact hf.aestronglyMeasurable)
    _ = ∫ X, -F X ∂(ν : Measure RealField) := integral_congr_ae he
    _ = _ := integral_neg _
  linarith only [hh]

theorem DirectedLaw.cutOffset_cross_fixed (hd : DirectedLaw ν) (hr : Reversible ν)
    (hi : MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField))
    (hs : 0 < t) (ht : t < 1) (x y : BraidSpace) :
    ∫ X, planarCross (cutOffset t x X) y ∂(ν : Measure RealField) = 0 := by
  have hh : SquarePlanar ν (cutOffset t x) := hd.cutOffset_coord hr hi hs ht x
  refine integral_zero_of_area_flip (hd.cutMove hr (LinearIsometryEquiv.neg ℝ) (x- -x))
    (hh.cross (.fixed ν y)) ?_
  filter_upwards [hd.cutOffset_neg hr hs ht x] with X he
  rw [he]
  simp only [planarCross,PiLp.neg_apply]
  ring

/-- A common reflection about the line of the two sources reverses the
area of the offsets. The two cuts need not occur at the same time. -/
theorem DirectedLaw.cutOffset_cross (hd : DirectedLaw ν) (hr : Reversible ν)
    (hi : MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField))
    (hs : 0 < s) (hs' : s < 1) (ht : 0 < t) (ht' : t < 1) (x y : BraidSpace) :
    ∫ X, planarCross (cutOffset s x X) (cutOffset t y X) ∂(ν : Measure RealField) = 0 := by
  obtain ⟨U,he,hu⟩ := exists_planar_reflection (y-x)
  rw [map_sub] at he
  let p := x-U x
  have hx : U x+p = x := by unfold p; abel
  have hy : U y+p = y := by unfold p; rw [← add_sub_assoc,add_sub_right_comm,he]; abel
  have hf : SquarePlanar ν (cutOffset s x) := hd.cutOffset_coord hr hi hs hs' x
  have hg : SquarePlanar ν (cutOffset t y) := hd.cutOffset_coord hr hi ht ht' y
  refine integral_zero_of_area_flip (hd.cutMove hr U p) (hf.cross hg) ?_
  filter_upwards [hd.cutOffset_move hr U p hs hs' x,hd.cutOffset_move hr U p ht ht' y]
    with X h₁ h₂
  rw [hx] at h₁
  rw [hy] at h₂
  rw [← h₁,← h₂,hu,neg_neg]

end FPP3
