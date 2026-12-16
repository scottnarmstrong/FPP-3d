module

public import FPP3.Scaling.RealField
public import FPP3.Braids.RationalTimeLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Costs on the open time domain
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

/-- Extend by zero off the open domain solely to keep endpoint arguments
independent of inequalities between their times. -/
noncomputable def realCost (X : RealField) : BraidCost :=
  fun s t x y => if h : s < t then X ⟨((s,x),(t,y)),h⟩ else 0

theorem realCost_apply (X : RealField) (h : s < t) (x y : BraidSpace) :
    realCost X s t x y = X ⟨((s,x),(t,y)),h⟩ := dite_eq_left h

theorem realCost_rational (X : RealField) (hl : l < m) (x y : BraidSpace) :
    realCost X l m x y = restrictTimes X (rationalStep l m hl) (x,y) := by
  rw [realCost_apply X (by exact_mod_cast hl : (l:ℝ)<m)]
  rfl

theorem realCost_tendsto {s' t' : ℕ → ℝ} {x' y' : ℕ → BraidSpace}
    (X : RealField) (hst : s < t)
    (hs : Tendsto s' atTop (𝓝 s)) (ht : Tendsto t' atTop (𝓝 t))
    (hx : Tendsto x' atTop (𝓝 x)) (hy : Tendsto y' atTop (𝓝 y)) :
    Tendsto (fun j => realCost X (s' j) (t' j) (x' j) (y' j)) atTop
      (𝓝 (realCost X s t x y)) := by
  have hh := (hs.prodMk_nhds hx).prodMk_nhds (ht.prodMk_nhds hy)
  refine Metric.tendsto_nhds.mpr ?_
  intro ε hε
  let z : RealChord := ⟨((s,x),(t,y)),hst⟩
  obtain ⟨δ,hδ,he⟩ := Metric.continuousAt_iff.mp (X.continuous.continuousAt (x := z)) ε hε
  filter_upwards [Metric.tendsto_nhds.mp hh δ hδ,hs.eventually_lt ht hst] with j hj hlt
  rw [realCost_apply _ hlt,realCost_apply _ hst]
  exact he hj

theorem realCost_continuous (X : RealField) (hst : s < t) :
    Continuous (fun p : BraidPair => realCost X s t p.1 p.2) := by
  simp only [realCost_apply _ hst]
  exact X.continuous.comp (((continuous_const.prodMk continuous_fst).prodMk
    (continuous_const.prodMk continuous_snd)).subtype_mk _)

end FPP3
