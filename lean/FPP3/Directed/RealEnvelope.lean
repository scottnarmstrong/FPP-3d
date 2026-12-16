module

public import FPP3.Directed.RealCost
public import FPP3.Scaling.DyadicSites
public import FPP3.Braids.GlobalEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Extending the space-time error estimate from rational times
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem rational_times (t : ℝ) :
    ∃ r : ℕ → ℚ, Tendsto (fun j => (r j : ℝ)) atTop (𝓝 t) := by
  choose r h using fun j => exists_rat_btwn (lt_add_of_pos_right t (timeMesh_pos j))
  refine ⟨r,Metric.tendsto_nhds.mpr ?_⟩
  intro ε hε
  filter_upwards [timeMesh_tendsto.eventually (gt_mem_nhds hε)] with j hj
  rw [Real.dist_eq,abs_of_pos (sub_pos.mpr (h j).1)]
  linarith only [(h j).2,hj]

def RealEnvelope (X : RealField) (a b K : ℝ) : Prop :=
  ∀ s t : ℝ, a ≤ s → s < t → t ≤ b → ∀ x y,
    |realCost X s t x y - kinetic (t-s) x y| ≤ K * (1 + ‖x‖ + ‖y‖)

theorem real_envelope (h : GlobalEnvelope (restrictTimes X)) (a b : ℝ) :
    ∃ K : ℝ, 0 ≤ K ∧ RealEnvelope X a b K := by
  obtain ⟨p,_,hp⟩ := exists_rat_btwn (sub_lt_self a zero_lt_one)
  obtain ⟨q,hq,_⟩ := exists_rat_btwn (lt_add_one b)
  obtain ⟨K,hK,he⟩ := h p q
  refine ⟨K,hK,?_⟩
  intro s t hs hst ht x y
  obtain ⟨l,hl⟩ := rational_times s
  obtain ⟨m,hm⟩ := rational_times t
  have hh := realCost_tendsto X hst hl hm (tendsto_const_nhds (x := x)) (tendsto_const_nhds (x := y))
  have hk : Tendsto (fun j => kinetic ((m j:ℝ) - l j) x y) atTop (𝓝 (kinetic (t-s) x y)) :=
    tendsto_const_nhds.div ((hm.sub hl).const_mul 2) (by have := sub_pos.mpr hst; positivity)
  refine le_of_tendsto (hh.sub hk).abs ?_
  filter_upwards [hl.eventually (le_mem_nhds (hp.trans_le hs)),
    hl.eventually_lt hm hst,hm.eventually (ge_mem_nhds (ht.trans_lt hq))] with j hj hlt hj'
  have hlm : l j < m j := by exact_mod_cast hlt
  have h' := he (l j) (m j) (by exact_mod_cast hj) hlm (by exact_mod_cast hj') x y
  rw [rationalError,rationalCost_apply _ hlm] at h'
  simpa only [realCost_rational _ hlm,Pi.sub_apply] using h'

end FPP3
