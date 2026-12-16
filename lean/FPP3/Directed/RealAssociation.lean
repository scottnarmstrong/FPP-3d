module

public import FPP3.Directed.Restriction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Positive association for decreasing events on the whole real-time field
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

attribute [local instance] realField_polish

theorem restrict_le {X Y : RealField} (h : FieldLe (restrictTimes X) (restrictTimes Y))
    (c : RealChord) : X c ≤ Y c := by
  obtain ⟨⟨⟨s,x⟩,⟨t,y⟩⟩,hst⟩ := c
  change s < t at hst
  obtain ⟨l,hl⟩ := rational_times s
  obtain ⟨m,hm⟩ := rational_times t
  have hh (Z : RealField) := realCost_tendsto Z hst hl hm
    (tendsto_const_nhds (x := x)) (tendsto_const_nhds (x := y))
  rw [← realCost_apply X hst x y,← realCost_apply Y hst x y]
  refine le_of_tendsto_of_tendsto (hh X) (hh Y) ?_
  filter_upwards [hl.eventually_lt hm hst] with j hj
  have hj' : l j < m j := by exact_mod_cast hj
  rw [realCost_rational _ hj',realCost_rational _ hj']
  exact h _ _

def AssociatedField (ν : ProbabilityMeasure RealField) : Prop :=
  LowerAssociated (ν : Measure RealField) (fun X c => X c)

theorem rational_lower_approximation {A : Set RealField} {ε : ℝ} (ν : ProbabilityMeasure RealField)
    (hA : MeasurableSet A) (ha : LowerObservation (fun X c => X c) A) (hε : 0 < ε) :
    ∃ (U : Set RationalField) (D : Set RealField), MeasurableSet U ∧
      LowerObservation orderObservations U ∧ A ⊆ restrictTimes ⁻¹' U ∪ D ∧
      restrictTimes ⁻¹' U ⊆ A ∪ D ∧ (ν : Measure RealField).real D ≤ ε := by
  have he : LowerObservation (orderObservations ∘ restrictTimes) A :=
    fun X Y h => ha X Y (restrict_le (orderObservations_le.mp h))
  have hg := orderObservations_continuous.measurable.comp restrictTimes_continuous.measurable
  obtain ⟨F,D,_,hd,hp,hr⟩ := cylinder_approximation (P := (ν : Measure RealField)) hg hA he hε
  refine ⟨orderObservations ⁻¹' cylinderPass F,D,
    orderObservations_continuous.measurable (cylinderPass_open _).measurableSet,
    cylinder_observation _ F,?_,?_,hd⟩
  · exact fun X hx => or_iff_not_imp_right.mpr fun hn => hp X hn hx
  intro X hx
  refine or_iff_not_imp_right.mpr fun hn => Classical.byContradiction fun hh => ?_
  exact cylinderReject_notMem (hr X hn hh) hx

theorem real_associated (ν : ProbabilityMeasure RealField)
    (h : RationalAssociated (ν.map restrictTimes)) : AssociatedField ν := by
  intro A B hA hB ha hb
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have hδ : 0 < ε/4 := by positivity
  obtain ⟨U,D,hu,h₁,h₂,h₃,hd⟩ := rational_lower_approximation ν hA ha hδ
  obtain ⟨W,F,hw,h₄,h₅,h₆,hf⟩ := rational_lower_approximation ν hB hb hδ
  have hp := approx_product_bound h₂ h₅ hd hf
  have he := h U W hu hw h₁ h₄
  have hm := restrictTimes_continuous.measurable
  change ((ν : Measure RealField).map restrictTimes).real U *
    ((ν : Measure RealField).map restrictTimes).real W ≤
      ((ν : Measure RealField).map restrictTimes).real (U ∩ W) at he
  simp only [measureReal_def,Measure.map_apply hm hu,Measure.map_apply hm hw,
    Measure.map_apply hm (hu.inter hw),preimage_inter] at he
  have hi : (restrictTimes ⁻¹' U) ∩ (restrictTimes ⁻¹' W) ⊆ A ∩ B ∪ (D ∪ F) := by
    rintro X ⟨hx,hy⟩
    exact (h₃ hx).elim (fun ha => (h₆ hy).elim (fun hb => Or.inl ⟨ha,hb⟩)
      (fun hf => Or.inr (Or.inr hf))) (fun hd => Or.inr (Or.inl hd))
  have hr := (measureReal_mono (μ := (ν : Measure RealField)) hi).trans
    ((measureReal_union_le _ _).trans (add_le_add le_rfl (measureReal_union_le _ _)))
  simp only [measureReal_def] at hp hr hd hf ⊢
  linarith only [hp,he,hr,hd,hf]

end FPP3
