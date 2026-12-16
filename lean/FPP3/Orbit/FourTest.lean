module

public import FPP3.Orbit.CommonGrid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Observing the total saving through four consecutive unit slabs
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

abbrev ThreeSites := BraidSpace × BraidSpace × BraidSpace

noncomputable def fourCost (p : ThreeSites) (X : RealField) : ℝ :=
  (realCost X 0 1 0 p.1 + realCost X 1 2 p.1 p.2.1) +
    (realCost X 2 3 p.2.1 p.2.2 + realCost X 3 4 p.2.2 0)

noncomputable def fourTest (p : ThreeSites) (X : RealField) : ℝ :=
  fourCost 0 X - fourCost p X

noncomputable def fourSaving (X : RealField) : ℝ :=
  fourCost 0 X - realCost X 0 4 0 0

theorem fourCost_continuous (p : ThreeSites) : Continuous (fourCost p) :=
  ((cost_eval (by norm_num : (0:ℝ) < 1) 0 p.1).add
    (cost_eval (by norm_num : (1:ℝ) < 2) p.1 p.2.1)).add
      ((cost_eval (by norm_num : (2:ℝ) < 3) p.2.1 p.2.2).add
        (cost_eval (by norm_num : (3:ℝ) < 4) p.2.2 0))

theorem fourTest_continuous (p : ThreeSites) : Continuous (fourTest p) :=
  (fourCost_continuous 0).sub (fourCost_continuous p)

theorem fourTest_sites (X : RealField) : Continuous fun p => fourTest p X := by
  have hc : Continuous (fun p : ThreeSites => ((0:BraidSpace),p.1)) :=
    continuous_const.prodMk continuous_fst
  have hd : Continuous (fun p : ThreeSites => (p.1,p.2.1)) :=
    continuous_fst.prodMk continuous_snd.fst
  have he : Continuous (fun p : ThreeSites => p.2) := continuous_snd
  have hf : Continuous (fun p : ThreeSites => (p.2.2,(0:BraidSpace))) :=
    continuous_snd.snd.prodMk continuous_const
  exact continuous_const.sub
    ((((realCost_continuous X (by norm_num : (0:ℝ) < 1)).comp hc).add
      ((realCost_continuous X (by norm_num : (1:ℝ) < 2)).comp hd)).add
      (((realCost_continuous X (by norm_num : (2:ℝ) < 3)).comp he).add
        ((realCost_continuous X (by norm_num : (3:ℝ) < 4)).comp hf)))

theorem fourTest_best (hc : CostComposes (realCost X)) :
    0 ≤ fourSaving X ∧ (∀ p, fourTest p X ≤ fourSaving X) ∧
      ∃ p, fourTest p X = fourSaving X := by
  obtain ⟨hl,z,hz⟩ := hc 0 2 4 (by norm_num) (by norm_num) 0 0
  have h₁ (v) := hc 0 1 2 (by norm_num) (by norm_num) 0 v
  have h₂ (v) := hc 2 3 4 (by norm_num) (by norm_num) v 0
  have hh (p : ThreeSites) : realCost X 0 4 0 0 ≤ fourCost p X :=
    (hl _).trans (add_le_add ((h₁ p.2.1).1 p.1) ((h₂ p.2.1).1 p.2.2))
  obtain ⟨x,hx⟩ := (h₁ z).2
  obtain ⟨y,hy⟩ := (h₂ z).2
  refine ⟨sub_nonneg.mpr (hh 0),fun p => sub_le_sub_left (hh p) _,(x,z,y),?_⟩
  rw [fourTest,fourSaving,hz,hx,hy]
  rfl

end FPP3
