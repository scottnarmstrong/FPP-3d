module

public import FPP3.Braids.CloneComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison for prescribed displacement of two paths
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

def TracksIn (a b : ℚ) (B : ℝ) (w : RationalTrajectory) : Prop :=
  ∀ i ∈ Icc a b, ‖w i‖ ≤ B

theorem tracksIn_closed (a b : ℚ) (B : ℝ) : IsClosed {w | TracksIn a b B w} :=
  closed_all fun i => closed_all fun _ => isClosed_le (continuous_apply i).norm continuous_const

theorem TracksIn.eqOn (h : TracksIn a b B w) (he : (Icc a b).EqOn w w') :
    TracksIn a b B w' := by
  intro i hi
  rw [← he hi]
  exact h i hi

def matchedTracks (a b : ℚ) (B δ : ℝ) (f : RationalTrajectory) :
    Set (RationalTrajectory × RationalTrajectory) :=
  {z | TracksIn a b B z.1 ∧ TracksIn a b B z.2 ∧
    ∀ i ∈ Icc a b, ‖z.1 i-z.2 i-f i‖ ≤ δ}

theorem matchedTracks_closed (a b : ℚ) (B δ : ℝ) (f : RationalTrajectory) :
    IsClosed (matchedTracks a b B δ f) := by
  refine ((tracksIn_closed _ _ _).preimage continuous_fst).inter
    (((tracksIn_closed _ _ _).preimage continuous_snd).inter ?_)
  refine closed_all fun i => closed_all fun _ => ?_
  exact isClosed_le (((((continuous_apply i).comp continuous_fst).sub
    ((continuous_apply i).comp continuous_snd))).sub continuous_const).norm continuous_const

theorem matchedTracks_local (a b : ℚ) (B δ H : ℝ) (f : RationalTrajectory) :
    LocalPairConstraints (fun _ : Unit × Bool => a) (fun _ => b)
      (fun _ => matchedTracks a b B δ f) (fun _ _ => H) := by
  refine ⟨fun _ => matchedTracks_closed _ _ _ _ _,fun _ => continuous_const,?_,
    fun _ _ _ _ => rfl⟩
  rintro i w w' u u' hl hr ⟨hw,hw',hd⟩
  refine ⟨hw.eqOn hl,hw'.eqOn hr,?_⟩
  intro j hj
  dsimp only
  rw [← hl hj,← hr hj]
  exact hd j hj

def matchedHit (a b : ℚ) (B δ H : ℝ) (f : RationalTrajectory) :
    Set (RationalField × RationalField) :=
  {z | ∃ w w', (w,w') ∈ matchedTracks a b B δ f ∧
    ActionLe z.1 w (Icc a b) a b H ∧ ActionLe z.2 w' (Icc a b) a b H}

def matchedDisjointHit (a b : ℚ) (B δ H : ℝ) (f : RationalTrajectory) :
    Set RationalField :=
  {X | ∃ w w', (w,w') ∈ matchedTracks a b B δ f ∧
    (∃ η : ℝ, 0 < η ∧ RationalGraphGap a b a b η w w') ∧
    ActionLe X w (Icc a b) a b H ∧ ActionLe X w' (Icc a b) a b H}

theorem matched_clone (hν : InterpolatedLimit ν) (hab : a < b)
    (B δ H : ℝ) (f : RationalTrajectory) :
    (ν : Measure RationalField).real (matchedDisjointHit a b B δ H f) ≤
      ((ν : Measure RationalField).prod (ν : Measure RationalField)).real
        (matchedHit a b B δ H f) := by
  have hh := clone_comparison hν (fun _ => hab) (matchedTracks_local a b B δ H f)
  refine (measureReal_mono ?_).trans (hh.trans (measureReal_mono ?_))
  · rintro X ⟨w,w',hw,hg,h₁,h₂⟩
    exact ⟨(),(w,w'),⟨hw,hg⟩,h₁,h₂⟩
  · rintro z ⟨_,w,hw,h₁,h₂⟩
    exact ⟨w.1,w.2,hw,h₁,h₂⟩

end FPP3
