module

public import FPP3.Braids.TubeTravel
public import FPP3.Braids.BandInfo
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The measurable decision at a prescribed running price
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
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}


def tubeAnchors (φ : ℚ → BraidSpace) (J : ℝ) (a b : ℚ) : Set RationalTrajectory :=
  {w | w a = φ a ∧ w b = φ b ∧ FollowsTube φ J a b w}

def tubeTest (φ : ℚ → BraidSpace) (J : ℝ) (a b : ℚ) (C : ℝ) : Set RationalField :=
  windowHit univ (tubeAnchors φ J a b) a b C

theorem tubeAnchors_closed (φ : ℚ → BraidSpace) (J : ℝ) (a b : ℚ) :
    IsClosed (tubeAnchors φ J a b) := by
  refine (isClosed_eq (continuous_apply a) continuous_const).inter
    ((isClosed_eq (continuous_apply b) continuous_const).inter ?_)
  exact closed_all fun i => closed_all fun _ =>
    isClosed_le ((continuous_apply i).dist continuous_const) continuous_const

theorem tubeTest_band (φ : ℚ → BraidSpace) (J : ℝ) (a b : ℚ) (C : ℝ) :
    MeasurableSet[bandInfo a b] (tubeTest φ J a b C) := by
  refine ⟨_,?_,windowHit_restrict le_rfl le_rfl _ _ _⟩
  exact MeasurableSet.iUnion fun n => actionHit_measurable
    ((pathWindow_compact isClosed_univ _ _ _).inter_left (tubeAnchors_closed φ J a b)) _ _ _ _

theorem tubeTest_iff (hx : GlobalEnvelope X) (hab : a ≤ b) :
    X ∈ tubeTest φ J a b C ↔ TubeTravel X φ J a b (φ a) (φ b) C := by
  have hh : LocalTrajectories (Icc a b) (tubeAnchors φ J a b) := by
    rintro w w' he ⟨ha,hb,hw⟩
    refine ⟨(he (left_mem_Icc.mpr hab)).symm.trans ha,
      (he (right_mem_Icc.mpr hab)).symm.trans hb,?_⟩
    intro i hi
    rw [← he hi]
    exact hw i hi
  rw [tubeTest,windowHit_iff hx hab hh (fun _ _ _ _ => mem_univ _)]
  constructor
  · rintro ⟨w,⟨ha,hb,hw⟩,he⟩
    exact ⟨w,ha,hb,hw,he⟩
  rintro ⟨w,ha,hb,hw,he⟩
  exact ⟨w,⟨ha,hb,hw⟩,he⟩

end FPP3
