module

public import FPP3.Directed.RealCost
public import FPP3.Braids.GeodesicRadiusBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A bounded minimizing position for each rational split
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem rational_bounded_split (X : RealField)
    (h : RationalComposes (restrictTimes X))
    (hK : 0 ≤ K) (hw : LinearEnvelope (restrictTimes X) p q K)
    (hp : p ≤ l) (hl : l < m) (hm : m < n) (hq : n ≤ q) (x y : BraidSpace) :
    (∀ z, realCost X l n x y ≤ realCost X l m x z + realCost X m n z y) ∧
    ∃ z, ‖z‖ ≤ geodesicRadius K (max ‖x‖ ‖y‖) ((q:ℝ)-p) ∧
      realCost X l n x y = realCost X l m x z + realCost X m n z y := by
  simp only [realCost_rational _ hl,realCost_rational _ hm,realCost_rational _ (hl.trans hm)]
  have he := (h l m n hl hm x y).1
  obtain ⟨w,hx,hy,hg⟩ :=
    (rational_action_min h (hl.trans hm) x y _).mp le_rfl
  have hh : ActionLe (restrictTimes X) w (Icc l n) l n
      (rationalCost (restrictTimes X) l n (w l) (w n)) := by
    rwa [rationalCost_apply _ (hl.trans hm),hx,hy]
  have ht : (n:ℝ)-l ≤ (q:ℝ)-p :=
    sub_le_sub (by exact_mod_cast hq) (by exact_mod_cast hp)
  have hz := (hw.restrict hp hq).geodesic_radius (R := max ‖x‖ ‖y‖) hK ht hl hm
    (by rw [hx]; exact le_max_left ‖x‖ ‖y‖) (by rw [hy]; exact le_max_right _ _) hh
  have hd := action_midpoint hg hl hm
  rw [hx,hy] at hd
  exact ⟨he,w m,hz,le_antisymm (he _) hd⟩

end FPP3
