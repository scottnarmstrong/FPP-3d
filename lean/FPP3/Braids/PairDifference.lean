module

public import FPP3.Braids.PairMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform continuity estimate for the product moment over all couplings
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped ENNReal Topology BoundedContinuousFunction RealInnerProductSpace

namespace FPP3

variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} {Q : Measure E} {p q : Ω → E} {F G : Lp ℝ 2 Q}

theorem pairMoment_dist (hp : MeasurePreserving p P Q) (hq : MeasurePreserving q P Q)
    (F G : Lp ℝ 2 Q) :
    dist (pairMoment hp hq F) (pairMoment hp hq G) ≤ dist F G * (‖F‖ + ‖G‖) := by
  let U := Lp.compMeasurePreserving (E := ℝ) (p := 2) p hp
  let V := Lp.compMeasurePreserving (E := ℝ) (p := 2) q hq
  have hU : Isometry U := Lp.isometry_compMeasurePreserving hp
  have hV : Isometry V := Lp.isometry_compMeasurePreserving hq
  have h₁ : dist ⟪U F,V F⟫ ⟪U G,V F⟫ ≤ dist F G * ‖F‖ := by
    rw [Real.dist_eq,← inner_sub_left]
    refine (abs_real_inner_le_norm _ _).trans_eq ?_
    rw [← dist_eq_norm,hU.dist_eq,Lp.norm_compMeasurePreserving]
  have h₂ : dist ⟪U G,V F⟫ ⟪U G,V G⟫ ≤ ‖G‖ * dist F G := by
    rw [Real.dist_eq,← inner_sub_right]
    refine (abs_real_inner_le_norm _ _).trans_eq ?_
    rw [← dist_eq_norm,hV.dist_eq,Lp.norm_compMeasurePreserving]
  refine (dist_triangle ⟪U F,V F⟫ ⟪U G,V F⟫ ⟪U G,V G⟫).trans ?_
  exact (add_le_add h₁ h₂).trans_eq (by ring)

end FPP3
