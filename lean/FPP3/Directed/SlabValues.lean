module

public import FPP3.Directed.RealEnvelope
public import FPP3.Braids.RationalRestriction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# All real-time observations in a slab come from its rational-time data
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

/-- Coordinates outside the slab are set to zero. The product σ-algebra
allows the entire family of real time and space evaluations. -/
noncomputable def slabValues (a b : ℝ) (X : RealField) (z : RealChord) : ℝ :=
  if a ≤ z.val.1.1 ∧ z.val.2.1 ≤ b then X z else 0

theorem interior_times (hst : s < t) :
    ∃ l m : ℕ → ℚ, (∀ j, s < (l j:ℝ) ∧ l j < m j ∧ (m j:ℝ) < t) ∧
      Tendsto (fun j => (l j : ℝ)) atTop (𝓝 s) ∧ Tendsto (fun j => (m j : ℝ)) atTop (𝓝 t) := by
  obtain ⟨d,h₁,h₂⟩ := exists_between hst
  choose l hl using fun j => exists_rat_btwn (lt_min h₁ (lt_add_of_pos_right _ (timeMesh_pos j)))
  choose m hm using fun j => exists_rat_btwn (max_lt h₂ (sub_lt_self _ (timeMesh_pos j)))
  refine ⟨l,m,fun j => ⟨(hl j).1,?_,(hm j).2⟩,Metric.tendsto_nhds.mpr ?_,Metric.tendsto_nhds.mpr ?_⟩
  · have hh := (lt_min_iff.mp (hl j).2).1.trans (max_lt_iff.mp (hm j).1).1
    exact_mod_cast hh
  · intro ε hε
    filter_upwards [timeMesh_tendsto.eventually (gt_mem_nhds hε)] with j hj
    rw [Real.dist_eq,abs_of_pos (sub_pos.mpr (hl j).1)]
    linarith only [hj,(lt_min_iff.mp (hl j).2).2]
  intro ε hε
  filter_upwards [timeMesh_tendsto.eventually (gt_mem_nhds hε)] with j hj
  rw [dist_comm,Real.dist_eq,abs_of_pos (sub_pos.mpr (hm j).2)]
  linarith only [hj,(max_lt_iff.mp (hm j).1).2]

theorem slab_measurable (a b : ℝ) :
    Measurable[MeasurableSpace.comap (restrictRational a b ∘ restrictTimes) inferInstance]
      (slabValues a b) := by
  let : MeasurableSpace RealField :=
    MeasurableSpace.comap (restrictRational a b ∘ restrictTimes) inferInstance
  have hr : Measurable (restrictRational a b ∘ restrictTimes) := Measurable.of_comap_le le_rfl
  apply Measurable.of_eval
  rintro ⟨⟨⟨s,x⟩,⟨t,y⟩⟩,hst⟩
  change s < t at hst
  change Measurable (fun X : RealField => if a ≤ s ∧ t ≤ b then X ⟨((s,x),(t,y)),hst⟩ else 0)
  by_cases h : a ≤ s ∧ t ≤ b
  · simp only [ite_eq_left h]
    obtain ⟨l,m,hh,hl,hm⟩ := interior_times hst
    let i (j) := rationalStep (l j) (m j) (hh j).2.1
    apply measurable_of_tendsto_metrizable
      (f := fun j X => (restrictRational a b ∘ restrictTimes) X (i j) (x,y))
    · intro j
      exact (continuous_eval_const (x,y)).measurable.comp ((measurable_pi_apply (i j)).comp hr)
    apply tendsto_pi_nhds.mpr
    intro X
    rw [← realCost_apply X hst x y]
    refine (realCost_tendsto X hst hl hm tendsto_const_nhds tendsto_const_nhds).congr fun j => ?_
    have ha : a ≤ stepStart (i j) := h.1.trans (hh j).1.le
    have hb : stepEnd (i j) ≤ b := (hh j).2.2.le.trans h.2
    rw [realCost_rational _ (hh j).2.1,Function.comp_apply,restrictRational_eq ha hb]
  simp only [ite_eq_right h]
  exact measurable_const

end FPP3
