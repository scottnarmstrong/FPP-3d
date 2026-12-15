module

public import FPP3.Braids.MatchedClone
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The squared probability bound for two disjoint low-correction paths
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}
variable {U : Set BraidSpace}
variable {d' e' i₁ i₂ : ℚ} {η : ℝ}
variable {A : Set RationalField} {Q : ProbabilityMeasure (RationalField × RationalField)}
variable {G : Set (RationalTrajectory × RationalTrajectory)}
variable {I : Type} {l₀ l₁ : I × Bool → ℚ}
    {F : I → Set (RationalTrajectory × RationalTrajectory)}
    {A₀ : I × Bool → RationalTrajectory → ℝ}

noncomputable def correctedBudget (i : RationalStep) (v : ℝ)
    (w : RationalTrajectory) : ℝ :=
  kinetic (stepSize i) (w i.val.1) (w i.val.2) - v

theorem correctedBudget_continuous (i : RationalStep) (v : ℝ) :
    Continuous (correctedBudget i v) :=
  (kinetic_continuous continuous_const (continuous_apply i.val.1) (continuous_apply i.val.2)
    (fun _ => (stepSize_pos i).ne')).sub continuous_const

theorem correctedBudget_eqOn (i : RationalStep) (v : ℝ)
    (he : (Icc i.val.1 i.val.2).EqOn w w') : correctedBudget i v w = correctedBudget i v w' := by
  rw [correctedBudget,correctedBudget,he (left_mem_Icc.mpr i.property.le),
    he (right_mem_Icc.mpr i.property.le)]

def FastTrack (X : RationalField) (i : RationalStep) (B v : ℝ) (w : RationalTrajectory) : Prop :=
  TracksIn i.val.1 i.val.2 B w ∧
  ActionLe X w (Icc i.val.1 i.val.2) i.val.1 i.val.2 (correctedBudget i v w)

def fastHit (T : Set RationalStep) (B v : ℝ) : Set RationalField :=
  {X | ∃ i ∈ T, ∃ x y : BraidSpace, ‖x‖ ≤ B ∧ ‖y‖ ≤ B ∧ rationalCorrection i X (x,y) ≤ -v}

theorem FastTrack.hit {T : Set RationalStep} (hi : i ∈ T) (h : FastTrack X i B v w) :
    X ∈ fastHit T B v := by
  have ha := left_mem_Icc.mpr i.property.le
  have hb := right_mem_Icc.mpr i.property.le
  refine ⟨i,hi,_,_,h.1 _ ha,h.1 _ hb,?_⟩
  have hh := actionLe_link h.2 ha hb i.property
  change X i (w i.val.1,w i.val.2) ≤ kinetic (stepSize i) (w i.val.1) (w i.val.2) - v at hh
  unfold rationalCorrection
  dsimp only
  linarith only [hh]

def fastDisjointHit (T : Set RationalStep) (B v : ℝ) : Set RationalField :=
  {X | ∃ i ∈ T, ∃ j ∈ T, ∃ w w', FastTrack X i B v w ∧ FastTrack X j B v w' ∧
    ∃ η : ℝ, 0 < η ∧ RationalGraphGap i.val.1 i.val.2 j.val.1 j.val.2 η w w'}

def cloneIndex (T : Set RationalStep) (i : (T × T) × Bool) : RationalStep :=
  if i.2 then i.1.2.val else i.1.1.val

def fastFamily (T : Set RationalStep) (B : ℝ) (i : T × T) :
    Set (RationalTrajectory × RationalTrajectory) :=
  {w | TracksIn i.1.val.val.1 i.1.val.val.2 B w} ×ˢ
    {w | TracksIn i.2.val.val.1 i.2.val.val.2 B w}

theorem fastFamily_local (T : Set RationalStep) (B v : ℝ) :
    LocalPairConstraints (fun i => (cloneIndex T i).val.1) (fun i => (cloneIndex T i).val.2)
      (fastFamily T B) (fun i => correctedBudget (cloneIndex T i) v) := by
  refine ⟨fun _ => (tracksIn_closed _ _ _).prod (tracksIn_closed _ _ _),
    fun _ => correctedBudget_continuous _ _,?_,fun i _ _ => correctedBudget_eqOn _ _⟩
  rintro i w w' u u' hl hr ⟨h₁,h₂⟩
  exact ⟨TracksIn.eqOn h₁ hl,TracksIn.eqOn h₂ hr⟩


theorem fast_clone (hν : InterpolatedLimit ν) (T : Set RationalStep) (B v : ℝ) :
    (ν : Measure RationalField).real (fastDisjointHit T B v) ≤
      ((ν : Measure RationalField).real (fastHit T B v))^2 := by
  have hh := clone_comparison hν (fun i => (cloneIndex T i).property) (fastFamily_local T B v)
  rw [pow_two,← measureReal_prod_prod]
  refine (measureReal_mono ?_).trans (hh.trans (measureReal_mono ?_))
  · rintro X ⟨i,hi,j,hj,w,w',h₁,h₂,hg⟩
    exact ⟨(⟨i,hi⟩,⟨j,hj⟩),(w,w'),⟨⟨h₁.1,h₂.1⟩,hg⟩,h₁.2,h₂.2⟩
  · rintro z ⟨i,w,hw,h₁,h₂⟩
    exact ⟨FastTrack.hit i.1.property ⟨hw.1,h₁⟩,FastTrack.hit i.2.property ⟨hw.2,h₂⟩⟩

end FPP3
