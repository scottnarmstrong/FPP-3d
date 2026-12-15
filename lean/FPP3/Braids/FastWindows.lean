module

public import FPP3.Braids.FastMeetingBound
public import FPP3.Braids.PriceSeparation
public import FPP3.Braids.InteriorObservation
public import FPP3.Braids.RegularTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact interior tests for a low-action segment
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


def fastWindow (i : RationalStep) (B : ℝ) (n : ℕ) :=
  pathWindow (Icc i.val.1 i.val.2) (closedBall 0 B) n n

theorem fastWindow_compact (i : RationalStep) (B : ℝ) (n : ℕ) :
    IsCompact (fastWindow i B n) := pathWindow_compact isClosed_closedBall _ _ _

theorem fastWindow_tracks (h : w ∈ fastWindow i B n) : TracksIn i.val.1 i.val.2 B w := by
  intro l hl
  simpa only [mem_closedBall,dist_zero_right] using h.2.1 l hl

theorem FastTrack.window (h : FastTrack X i B v w) (hX : GlobalEnvelope X) :
    ∃ n : ℕ, ∃ u ∈ fastWindow i B n,
      (Icc i.val.1 i.val.2).EqOn w u ∧
      ActionLe X u (Icc i.val.1 i.val.2) i.val.1 i.val.2 (correctedBudget i v u) := by
  obtain ⟨b,g,u,hu,hu',hw⟩ := compact_action_witness hX i.property h.2
  obtain ⟨n,hn⟩ := RegularTrack.window ⟨b,g,hu⟩
  rw [correctedBudget_eqOn i v hu'] at hw
  refine ⟨n,u,⟨hn.1,?_,hn.2.2⟩,hu',hw⟩
  intro l hl
  rw [← hu' hl,mem_closedBall,dist_zero_right]
  exact h.1 l hl

def fastAction (i : RationalStep) (v : ℝ) (X : RationalField) (w : RationalTrajectory) :=
  ActionLe X w (Icc i.val.1 i.val.2) i.val.1 i.val.2 (correctedBudget i v w)

theorem fastAction_interior {U : Type*} [TopologicalSpace U] {K : Set U}
    {f : U → RationalTrajectory} (hf : Continuous f) (hi : i ∈ stepsAt o)
    (hk : f '' K ⊆ fastWindow i B n) (v : ℝ) :
    @CompactObservation RationalField U (interiorInfo o (o+1) (closedBall 0 B)) _
      K (fun X z => fastAction i v X (f z)) := by
  have ht : (i.val.2:ℝ) ≤ (o:ℝ)+1 := by exact_mod_cast hi.2
  have hs : (o:ℝ) ≤ (i.val.1:ℝ) := by exact_mod_cast hi.1
  let : MeasurableSpace RationalField := interiorInfo o (o+1) (closedBall 0 B)
  exact CompactObservation.action (Z:=id) (d:=fun w => correctedBudget i v (f w)) hf
    ((correctedBudget_continuous i v).comp hf) i.property hs ht (Nat.cast_nonneg n)
    hk (fun _ h => h)

end FPP3
