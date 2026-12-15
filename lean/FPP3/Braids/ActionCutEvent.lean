module

public import FPP3.Braids.FieldView
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Splitting a compact path test at a rational time by countable budget tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


def cutWitness (a l b : ℚ) (L : Set RationalTrajectory) (u v : ℝ) : Set RationalField :=
  {X | ∃ w ∈ L, ActionLe X w (Icc a l) a l u ∧ ActionLe X w (Icc l b) l b v}

def cutObservation (a l b : ℚ) (L : Set RationalTrajectory) (c : ℝ) : Set RationalField :=
  ⋂ n : ℕ, ⋃ q : ℚ, cutWitness a l b L q (c + dyadicSize n - q)

theorem actionHit_cost_closed (hL : IsCompact L) (X : RationalField) (a b : ℚ) :
    IsClosed {c | X ∈ actionHit L (Icc a b) a b c} := by
  refine closed_witness (A:=fun (c : ℝ) (w : RationalTrajectory) =>
    ActionLe X w (Icc a b) a b c) hL ?_
  exact (actionLe_epigraph_closed _ _ _).preimage
    ((continuous_const.prodMk continuous_snd).prodMk continuous_fst)

theorem actionHit_cut (hX : RationalComposes X) (hL : IsCompact L)
    (ha : a ≤ l) (hb : l ≤ b) :
    X ∈ actionHit L (Icc a b) a b c ↔ X ∈ cutObservation a l b L c := by
  rw [cutObservation,mem_iInter]
  constructor
  · rintro ⟨w,hw,h⟩ n
    obtain ⟨u,v,hl,hr,he⟩ := actionLe_split ha hb h
    obtain ⟨q,hq,hq'⟩ := exists_rat_btwn (lt_add_of_pos_right u (dyadicSize_pos n))
    exact mem_iUnion.mpr ⟨q,w,hw,hl.raise hq.le,hr.raise (by linarith only [he,hq'])⟩
  intro h
  have ht : Tendsto (fun n => c + dyadicSize n) atTop (𝓝 c) := by
    simpa only [add_zero] using dyadicSize_tendsto.const_add c
  refine (actionHit_cost_closed hL X a b).mem_of_tendsto ht (Eventually.of_forall ?_)
  intro n
  obtain ⟨q,w,hw,hl,hr⟩ := mem_iUnion.mp (h n)
  exact ⟨w,hw,actionLe_join hX ha hb hl hr (by linarith only)⟩

end FPP3
