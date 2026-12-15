module

public import FPP3.Braids.WindowLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Forcing a low-action crossing inside a closed region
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
attribute [local instance] rational_second_countable rational_borel_space rational_polish

def confinedPaths (E : Set BraidSpace) (a b : ℚ) (x y : BraidSpace) :
    Set RationalTrajectory :=
  {w | w a = x ∧ w b = y ∧ ∀ i ∈ Icc a b, w i ∈ E}

theorem confinedPaths_closed (hE : IsClosed E) (a b : ℚ) (x y : BraidSpace) :
    IsClosed (confinedPaths E a b x y) :=
  (isClosed_eq (continuous_apply a) continuous_const).inter
    ((isClosed_eq (continuous_apply b) continuous_const).inter
      (closed_all fun i => closed_all fun _ => hE.preimage (continuous_apply i)))

theorem confinedPaths_local (E : Set BraidSpace) (hab : a ≤ b) (x y : BraidSpace) :
    LocalTrajectories (Icc a b) (confinedPaths E a b x y) := by
  rintro w w' he ⟨hl,hr,hw⟩
  refine ⟨(he (left_mem_Icc.mpr hab)).symm.trans hl,
    (he (right_mem_Icc.mpr hab)).symm.trans hr,fun i hi => ?_⟩
  rw [← he hi]
  exact hw i hi

def confinedCrossing (E : Set BraidSpace) (a b : ℚ) (x y : BraidSpace) (D : ℝ) :
    Set RationalField :=
  windowHit E (confinedPaths E a b x y) a b D

theorem confinedCrossing_iff (hX : GlobalEnvelope X) (hab : a ≤ b) :
    X ∈ confinedCrossing E a b x y D ↔
      ∃ w, w a = x ∧ w b = y ∧ (∀ i ∈ Icc a b, w i ∈ E) ∧ ActionLe X w (Icc a b) a b D := by
  rw [confinedCrossing,windowHit_iff hX hab (confinedPaths_local E hab x y)
    (fun _ hw => hw.2.2)]
  constructor
  · rintro ⟨w,⟨hl,hr,hw⟩,ha⟩
    exact ⟨w,hl,hr,hw,ha⟩
  · rintro ⟨w,hl,hr,hw,ha⟩
    exact ⟨w,⟨hl,hr,hw⟩,ha⟩

theorem confinedCrossing_spatial (hE : IsClosed E) (hab : a < b)
    (x y : BraidSpace) (D : ℝ) :
    MeasurableSet[spatialActionInfo E] (confinedCrossing E a b x y D) :=
  windowHit_spatial hE (confinedPaths_closed hE a b x y) hab D

theorem confinedCrossing_lowering (hν : InterpolatedLimit ν) (hδ : 0 < δ)
    (hd : ∀ x ∈ E, ∀ y ∈ E', 3*δ < dist x y) (hE : IsClosed E) (hE' : IsClosed E')
    (hab : a < b) (hs : s ≤ (a:ℝ)) (ht : (b:ℝ) ≤ t)
    (hp : (ν : Measure RationalField) (confinedCrossing E a b x y D) ≠ 0) :
    ∃ (R : ProbabilityMeasure (RationalField × RationalField))
      (κ : Kernel RationalField RationalField),
      IsMarkovKernel κ ∧ (ν : Measure RationalField) ⊗ₘ κ = (R : Measure (RationalField × RationalField)) ∧
      LocalLowering ν (confinedCrossing E a b x y D) s t E' R ∧
      ∀ A, MeasurableSet[exteriorInfo s t E'] A → ∀ B,
        ((((ν : Measure RationalField)[|confinedCrossing E a b x y D])[|A]) B) ≤
          ((ν : Measure RationalField) (confinedCrossing E a b x y D))⁻¹ *
            ((ν : Measure RationalField)[|A]) B := by
  have hm := confinedCrossing_spatial hE hab x y D
  obtain ⟨R,hr⟩ := local_lowering hν.2.2.2.1 hν.1.2.2.2.2.2.1 hν.2.1 hδ hd hE'
    hm (windowHit_restrict hs ht E (confinedPaths E a b x y) D)
    (windowHit_lower _ _ _ _ _) hp
  exact ⟨R,_,inferInstanceAs (IsMarkovKernel (R : Measure (RationalField × RationalField)).condKernel),
    hr.1.kernel,hr,fun _ hA => hr.exterior_density hA (spatialActionInfo_le E _ hm)⟩

end FPP3
