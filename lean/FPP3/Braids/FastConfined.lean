module

public import FPP3.Braids.FastInterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confined tests certify the action lower bound and force contact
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


theorem fastCheap_subset (o : ℚ) (B v : ℝ) :
    fastCheap o B v ⊆ fastHit (stepsAt o) B v := by
  rintro X ⟨i,n,w,hw,ha⟩
  exact FastTrack.hit i.property ⟨fastWindow_tracks hw,ha⟩

theorem fastSplit_subset (o : ℚ) (B v : ℝ) :
    fastSplit o B v ⊆ {X | ¬ FastMeeting X o B v} := by
  rintro X ⟨i,j,m,n,u,z,⟨⟨hz,hz'⟩,hg⟩,hl,hr⟩ h
  have he := h _ i.property _ j.property z.1 z.2
    ⟨fastWindow_tracks hz,hl⟩ ⟨fastWindow_tracks hz',hr⟩
  have hu : 0 < (u.val:ℝ) := by exact_mod_cast u.property
  exact he.ne_empty (Set.disjoint_iff_inter_eq_empty.mp (hg.disjoint hu))

theorem fast_lower (hX : GlobalEnvelope X) (h : X ∉ fastCheap o B v)
    (hi : i ∈ stepsAt o) (hw : TracksIn i.val.1 i.val.2 B w)
    (ha : ActionLe X w (Icc i.val.1 i.val.2) i.val.1 i.val.2 D) :
    correctedBudget i v w < D := by
  by_contra! h'
  obtain ⟨n,u,hu,_,hu'⟩ := FastTrack.window (v:=v) (i:=i) ⟨hw,ha.raise h'⟩ hX
  exact h ⟨⟨i,hi⟩,n,u,hu,hu'⟩

theorem fast_contact (hX : GlobalEnvelope X) (h : X ∉ fastSplit o B v) :
    FastMeeting X o B v := by
  apply fast_meeting_of_no_disjoint
  rintro ⟨i,hi,j,hj,w,w',hw,hw',η,hη,hg⟩
  obtain ⟨m,f,hf,hf',ha⟩ := FastTrack.window hw hX
  obtain ⟨n,g,hg',hg'',ha'⟩ := FastTrack.window hw' hX
  obtain ⟨q,hq,hq'⟩ := exists_rat_btwn hη
  have hq₀ : (0:ℚ) < q := by exact_mod_cast hq
  exact h ⟨⟨i,hi⟩,⟨j,hj⟩,m,n,⟨q,hq₀⟩,(f,g),⟨⟨hf,hg'⟩,
    (hg.eqOn hf' hg'').mono hq'.le⟩,ha,ha'⟩

def confinedFailure (o : ℚ) (H ε ζ : ℝ) :=
  fastCheap o (3*H) ((1+ζ)*H) ∪ fastSplit o (3*H) ((1-ε)*H)

theorem confinedFailure_interior (o : ℚ) (H ε ζ : ℝ) :
    MeasurableSet[interiorInfo o (o+1) (closedBall 0 (3*H))] (confinedFailure o H ε ζ) :=
  (fastCheap_interior _ _ _).union (fastSplit_interior _ _ _)

theorem confinedFailure_subset (o : ℚ) (H ε ζ : ℝ) :
    confinedFailure o H ε ζ ⊆ fastFailure o H ε ζ :=
  union_subset_union ((fastCheap_subset _ _ _).trans subset_union_left) (fastSplit_subset _ _ _)

end FPP3
