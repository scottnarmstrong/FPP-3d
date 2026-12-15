module

public import FPP3.Braids.CubeCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summable jumps confine sublevel sets uniformly over a starting ball
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

def RationalCoercive (X : RationalField) : Prop :=
  ∀ (i : RationalStep) (B c : ℝ), ∃ K : Set BraidSpace, IsCompact K ∧
    ∀ x y, ‖x‖ ≤ B → X i (x,y) ≤ c → y ∈ K

theorem coercive_slice (hr : 0 < r) (hs : Summable (fun k => jumpReward i r 1 k X)) (c : ℝ) :
    ∃ K : Set BraidSpace, IsCompact K ∧
      ∀ x y, ‖x‖ ≤ r/2 → X i (x,y) ≤ c → y ∈ K := by
  let S := {k | ¬ jumpReward i r 1 k X < exp (-c)}
  have hS : S.Finite := eventually_cofinite.mp
    (hs.tendsto_cofinite_zero.eventually (gt_mem_nhds (exp_pos (-c))))
  refine ⟨⋃ k ∈ S, labelCube r k,hS.isCompact_biUnion (fun k _ =>
    labelCube_compact hr.le k),?_⟩
  intro x y hx hy
  obtain ⟨k,hk⟩ := jumpCells_cover hr hx y
  have he := le_jumpReward i hr.le zero_lt_one X hk
  rw [neg_one_mul] at he
  exact mem_biUnion (s := S) (((exp_le_exp.mpr (neg_le_neg hy)).trans he).not_gt) hk.2

end FPP3
