module

public import FPP3.Braids.StretchClone
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Intersections of closed space-time graphs
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}
variable {ζ : ℝ} {w' : RationalTrajectory}

def trackGraph (a b : ℚ) (w : RationalTrajectory) : Set (ℝ × BraidSpace) :=
  closure ((fun t : ℚ => ((t:ℝ),w t)) '' Icc a b)

theorem trackGraph_mem (ht : u ∈ Icc a b) (w : RationalTrajectory) :
    ((u:ℝ),w u) ∈ trackGraph a b w :=
  subset_closure (mem_image_of_mem _ ht)

theorem TracksIn.graph_compact (h : TracksIn a b B w) : IsCompact (trackGraph a b w) := by
  have hc := (isCompact_Icc (a := (a:ℝ)) (b := (b:ℝ))).prod
    (isCompact_closedBall (0:BraidSpace) B)
  refine hc.of_isClosed_subset isClosed_closure (closure_minimal ?_ hc.isClosed)
  rintro _ ⟨i,hi,rfl⟩
  exact ⟨⟨show (a:ℝ) ≤ (i:ℝ) by exact_mod_cast hi.1,show (i:ℝ) ≤ (b:ℝ) by exact_mod_cast hi.2⟩,
    mem_closedBall.mpr ((dist_zero_right _).trans_le (h i hi))⟩

theorem disjoint_graph_gap (hab : a ≤ b) (hde : d ≤ e)
    (hl : TracksIn a b B w) (hr : TracksIn d e B w')
    (hd : Disjoint (trackGraph a b w) (trackGraph d e w')) :
    ∃ η : ℝ, 0 < η ∧ RationalGraphGap a b d e η w w' := by
  have hc := hl.graph_compact.prod hr.graph_compact
  have hs : (trackGraph a b w ×ˢ trackGraph d e w').Nonempty :=
    ⟨(((a:ℝ),w a),((d:ℝ),w' d)),trackGraph_mem (left_mem_Icc.mpr hab) w,trackGraph_mem (left_mem_Icc.mpr hde) w'⟩
  obtain ⟨⟨p,q⟩,hpq,hm⟩ := hc.exists_isMinOn hs (continuous_fst.dist continuous_snd).continuousOn
  have hne : p ≠ q := by
    rintro rfl
    exact disjoint_left.mp hd hpq.1 hpq.2
  refine ⟨dist p q,dist_pos.mpr hne,?_⟩
  intro l hl m hr
  have hh : dist p q ≤ dist ((l:ℝ),w l) ((m:ℝ),w' m) :=
    hm (show (((l:ℝ),w l),(m:ℝ),w' m) ∈ trackGraph a b w ×ˢ trackGraph d e w' from
      ⟨trackGraph_mem hl w,trackGraph_mem hr w'⟩)
  rwa [Prod.dist_eq,Real.dist_eq] at hh

def FastMeeting (X : RationalField) (o : ℚ) (B v : ℝ) : Prop :=
  ∀ i ∈ stepsAt o, ∀ j ∈ stepsAt o, ∀ w w', FastTrack X i B v w → FastTrack X j B v w' →
    (trackGraph i.val.1 i.val.2 w ∩ trackGraph j.val.1 j.val.2 w').Nonempty

theorem fast_meeting_of_no_disjoint
    (h : X ∉ fastDisjointHit (stepsAt o) B v) : FastMeeting X o B v := by
  intro i hi j hj w w' hw hw'
  by_contra hf
  have hd := Set.disjoint_iff_forall_ne.mpr
    (fun p hp q hq he => hf ⟨p,hp,he.symm ▸ hq⟩)
  exact h ⟨i,hi,j,hj,w,w',hw,hw',
    disjoint_graph_gap i.property.le j.property.le hw.1 hw'.1 hd⟩

end FPP3
