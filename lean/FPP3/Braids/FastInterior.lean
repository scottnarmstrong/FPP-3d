module

public import FPP3.Braids.FastWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two confined failures in the interior sigma field
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


def fastCheap (o : ℚ) (B v : ℝ) : Set RationalField :=
  {X | ∃ i : stepsAt o, ∃ n : ℕ, ∃ w ∈ fastWindow i.val B n, fastAction i.val v X w}

def fastPairWindow (i j : RationalStep) (B : ℝ) (m n : ℕ) (u : ℝ) :=
  fastWindow i B m ×ˢ fastWindow j B n ∩
    {z | RationalGraphGap i.val.1 i.val.2 j.val.1 j.val.2 u z.1 z.2}

def fastSplit (o : ℚ) (B v : ℝ) : Set RationalField :=
  {X | ∃ i : stepsAt o, ∃ j : stepsAt o, ∃ m n : ℕ, ∃ u : Ioi (0 : ℚ),
    ∃ z ∈ fastPairWindow i.val j.val B m n u.val,
      fastAction i.val v X z.1 ∧ fastAction j.val v X z.2}

theorem fastCheap_interior (o : ℚ) (B v : ℝ) :
    MeasurableSet[interiorInfo o (o+1) (closedBall 0 B)] (fastCheap o B v) := by
  let : MeasurableSpace RationalField := interiorInfo o (o+1) (closedBall 0 B)
  unfold fastCheap
  rw [ofPred_exists]
  refine MeasurableSet.iUnion fun i => ?_
  rw [ofPred_exists]
  refine MeasurableSet.iUnion fun n => ?_
  exact (fastAction_interior continuous_id i.property
    (image_id (fastWindow i.val B n)).subset v).measurable (fastWindow_compact _ _ _)

theorem fastSplit_interior (o : ℚ) (B v : ℝ) :
    MeasurableSet[interiorInfo o (o+1) (closedBall 0 B)] (fastSplit o B v) := by
  let : MeasurableSpace RationalField := interiorInfo o (o+1) (closedBall 0 B)
  unfold fastSplit
  rw [ofPred_exists]
  refine MeasurableSet.iUnion fun i => ?_
  rw [ofPred_exists]
  refine MeasurableSet.iUnion fun j => ?_
  rw [ofPred_exists]
  refine MeasurableSet.iUnion fun m => ?_
  rw [ofPred_exists]
  refine MeasurableSet.iUnion fun n => ?_
  rw [ofPred_exists]
  refine MeasurableSet.iUnion fun u => ?_
  let K := fastPairWindow i.val j.val B m n u.val
  have hk : IsCompact K := ((fastWindow_compact _ _ _).prod (fastWindow_compact _ _ _))
    |>.inter_right (rationalGraphGap_closed _ _ _ _ _)
  have hl : Prod.fst '' K ⊆ fastWindow i.val B m := by
    rintro _ ⟨z,hz,rfl⟩
    exact hz.1.1
  have hr : Prod.snd '' K ⊆ fastWindow j.val B n := by
    rintro _ ⟨z,hz,rfl⟩
    exact hz.1.2
  exact ((fastAction_interior continuous_fst i.property hl v).and
    (fastAction_interior continuous_snd j.property hr v)).measurable hk

end FPP3
