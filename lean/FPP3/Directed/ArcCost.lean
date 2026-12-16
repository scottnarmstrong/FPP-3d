module

public import FPP3.Directed.BlockField
public import FPP3.Directed.RationalArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Equality of the costs at every real subdivision
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

noncomputable def blockArcCost (X : RealField) (a b : ℝ) (γ : C(ℝ,BraidSpace)) (s t : ℝ) :=
  realCost X (intervalTime a b s) (intervalTime a b t) (γ s) (γ t)

theorem blockArcCost_tendsto {s' t' : ℕ → ℝ} (X : RealField) (hab : a < b)
    (γ : C(ℝ,BraidSpace)) (hst : s < t)
    (hs : Tendsto s' atTop (𝓝 s)) (ht : Tendsto t' atTop (𝓝 t)) :
    Tendsto (fun j => blockArcCost X a b γ (s' j) (t' j)) atTop (𝓝 (blockArcCost X a b γ s t)) :=
  realCost_tendsto X (intervalTime_mono hab hst)
    (((intervalTime_continuous a b).tendsto s).comp hs)
    (((intervalTime_continuous a b).tendsto t).comp ht)
    ((γ.continuous.tendsto s).comp hs) ((γ.continuous.tendsto t).comp ht)

theorem blockArcCost_split {γ : C(ℝ,BraidSpace)} (hab : a < b)
    (h : RationalOptimal (blockField X hab) γ)
    (hs : 0 ≤ s) (hst : s < t) (htu : t < u) (hu : u ≤ 1) :
    blockArcCost X a b γ s u = blockArcCost X a b γ s t + blockArcCost X a b γ t u := by
  obtain ⟨l,hl,hl'⟩ := unit_times (show s ∈ Icc (0:ℝ) 1 from ⟨hs,(hst.trans htu).le.trans hu⟩)
  obtain ⟨m,_,hm'⟩ := unit_times (show t ∈ Icc (0:ℝ) 1 from ⟨hs.trans hst.le,htu.le.trans hu⟩)
  obtain ⟨n,hn,hn'⟩ := unit_times (show u ∈ Icc (0:ℝ) 1 from ⟨hs.trans (hst.trans htu).le,hu⟩)
  have he := blockArcCost_tendsto X hab γ (hst.trans htu) hl' hn'
  have he' := (blockArcCost_tendsto X hab γ hst hl' hm').add (blockArcCost_tendsto X hab γ htu hm' hn')
  refine tendsto_nhds_unique he (he'.congr' ?_)
  filter_upwards [hl'.eventually_lt hm' hst,hm'.eventually_lt hn' htu] with j h₁ h₂
  have hh := h (l j) (m j) (n j) (hl j).1 (by exact_mod_cast h₁) (by exact_mod_cast h₂) (hn j).2
  simp only [blockField_apply,← mul_add,mul_right_inj' (sub_pos.mpr hab).ne'] at hh
  exact hh.symm

end FPP3
