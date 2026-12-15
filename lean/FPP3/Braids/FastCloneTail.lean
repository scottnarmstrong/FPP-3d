module

public import FPP3.Braids.FastClone
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two-path tail bounds on all short rational subintervals of a unit window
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

def shortSteps (o : ℚ) (n : ℕ) : Set RationalStep :=
  {i | o ≤ i.val.1 ∧ i.val.2 ≤ o+1 ∧ stepSize i ≤ dyadicSize n}

theorem rationalCorrection_eq_error (i : RationalStep) (X : RationalField)
    (x y : BraidSpace) : rationalCorrection i X (x,y) =
      rationalError X i.val.1 i.val.2 x y := by
  rw [rationalError,rationalCost_apply _ i.property]
  rfl

theorem fastHit_subset (hB : B ≤ (2:ℝ)^m) (hv : enlargedBudget α C v m n < Z) :
    fastHit (shortSteps o n) B Z ⊆ {X | ¬ RationalInterpolation X o α C v} := by
  rintro X ⟨i,⟨hl,hr,ht⟩,x,y,hx,hy,hz⟩ hh
  have he := hh m n i.val.1 i.val.2 hl i.property hr ht x y (hx.trans hB) (hy.trans hB)
  rw [rationalCorrection_eq_error] at hz
  linarith only [hz,(abs_le.mp he).1,hv]

theorem fast_clone_tail (hν : InterpolatedLimit ν) :
    ∃ C : ℝ, 0 < C ∧ ∀ (o : ℚ) (m n : ℕ) (B v Z : ℝ), B ≤ (2:ℝ)^m → 0 ≤ v →
      enlargedBudget ((1:ℝ)/3) C v m n < Z →
      (ν : Measure RationalField).real (fastHit (shortSteps o n) B Z) ≤ 5000*exp (-v) ∧
      (ν : Measure RationalField).real (fastDisjointHit (shortSteps o n) B Z) ≤
        (5000*exp (-v))^2 := by
  obtain ⟨C,hC,hh⟩ := hν.2.2.2.2.2
  refine ⟨C,hC,?_⟩
  intro o m n B v Z hB hv hZ
  have hl := (measureReal_mono (fastHit_subset hB hZ)).trans (hh o v hv)
  exact ⟨hl,(fast_clone hν _ B Z).trans (pow_le_pow_left₀ measureReal_nonneg hl _)⟩

end FPP3
