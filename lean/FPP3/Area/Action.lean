module

public import FPP3.Area.Chord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Equivariance of displacements for two or more geodesics
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

theorem DirectedLaw.cutOffset_move (hd : DirectedLaw ν) (hr : Reversible ν)
    (U : PlaneMotion) (p : BraidSpace) (hs : 0 < t) (ht : t < 1) (x : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RealField),
      U (cutOffset t x (FPP3.cutMove U p X)) = cutOffset t (U x+p) X := by
  have hm := (hd.cutMove hr U p).quasiMeasurePreserving
  filter_upwards [hd.cutPoint hs ht (U x+p),hm.ae (hd.cutPoint hs ht x)] with X hv hw
  have he := (isOffset_move U p hs ht X x _).mp hw.1
  exact add_right_cancel (hv.2 _ he)

theorem DirectedLaw.cutOffset_shift (hd : DirectedLaw ν) (hr : Reversible ν)
    (hs : 0 < t) (ht : t < 1) (x : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RealField),
      cutOffset t 0 (FPP3.cutMove (LinearIsometryEquiv.refl ℝ _) x X) = cutOffset t x X := by
  filter_upwards [hd.cutOffset_move hr (LinearIsometryEquiv.refl ℝ _) x hs ht 0] with X he
  rw [map_zero,zero_add] at he
  exact he

theorem DirectedLaw.cutOffset_neg (hd : DirectedLaw ν) (hr : Reversible ν)
    (hs : 0 < t) (ht : t < 1) (x : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RealField),
      cutOffset t x (FPP3.cutMove (LinearIsometryEquiv.neg ℝ) (x- -x) X) =
        -cutOffset t x X := by
  filter_upwards [hd.cutOffset_move hr (LinearIsometryEquiv.neg ℝ) (x- -x) hs ht x]
    with X he
  change -cutOffset _ _ _ = cutOffset _ (-x+(x- -x)) _ at he
  rw [add_sub_cancel] at he
  exact neg_eq_iff_eq_neg.mp he

end FPP3
