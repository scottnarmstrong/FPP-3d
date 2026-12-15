module

public import FPP3.Braids.SmallWindows
public import FPP3.Braids.ShellInflation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent restrictions to dyadic half-annuli in time
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish


def shellLeft (σ : Bool) : ℚ := if σ then -1 else 1/2

def shellRight (σ : Bool) : ℚ := if σ then -(1/2) else 1

def shellStart (t : ℚ) (σ : Bool) (j : ℕ) : ℚ :=
  dyadicRat j * shellLeft σ + t

def shellStop (t : ℚ) (σ : Bool) (j : ℕ) : ℚ :=
  dyadicRat j * shellRight σ + t

theorem dyadicRat_half (j : ℕ) : dyadicRat (j+1) = dyadicRat j/2 := by
  apply Rat.cast_injective (α:=ℝ)
  rw [dyadicRat_cast,dyadicSize_half,Rat.cast_div,dyadicRat_cast,Rat.cast_ofNat]

theorem shellInterval_bounds (t : ℚ) (j : ℕ) :
    shellStart t true j = t - dyadicRat j ∧
    shellStop t true j = t - dyadicRat (j+1) ∧
    shellStart t false j = t + dyadicRat (j+1) ∧
    shellStop t false j = t + dyadicRat j := by
  rw [dyadicRat_half]
  simp only [shellStart,shellStop,shellLeft,shellRight,ite_true,ite_false,Bool.false_eq_true]
  exact ⟨by ring,by ring,by ring,by ring⟩

theorem shellInterval_disjoint (t : ℚ) (σ : Bool) (h : j < k) :
    Disjoint (Ioo (shellStart t σ j : ℝ) (shellStop t σ j : ℝ))
      (Ioo (shellStart t σ k : ℝ) (shellStop t σ k : ℝ)) := by
  have hh := dyadicSize_antitone (show j+1 ≤ k from h)
  refine disjoint_left.mpr ?_
  intro x hx hy
  cases σ
  · rw [(shellInterval_bounds t j).2.2.1,Rat.cast_add,dyadicRat_cast] at hx
    rw [(shellInterval_bounds t k).2.2.2,Rat.cast_add,dyadicRat_cast] at hy
    linarith only [hx.1,hy.2,hh]
  rw [(shellInterval_bounds t j).2.1,Rat.cast_sub,dyadicRat_cast] at hx
  rw [(shellInterval_bounds t k).1,Rat.cast_sub,dyadicRat_cast] at hy
  linarith only [hx.2,hy.1,hh]

noncomputable def shellObservation (t : ℚ) (σ : Bool) (j : ℕ) :=
  restrictRational (shellStart t σ j) (shellStop t σ j)

theorem shellObservation_measurable (t : ℚ) (σ : Bool) (j : ℕ) :
    Measurable (shellObservation t σ j) := (restrictRational_continuous _ _).measurable

theorem shellObservation_independent (hi : RationalIndependent ν) (t : ℚ) (σ : Bool) (N : ℕ) :
    iIndepFun (fun i : Fin N => shellObservation t σ i.val) (ν : Measure RationalField) := by
  refine hi (Fin N) (fun i => (shellStart t σ i.val:ℝ))
    (fun i => (shellStop t σ i.val:ℝ)) ?_
  intro i j hij
  rcases hij.lt_or_gt with h|h
  · exact shellInterval_disjoint t σ (show i.val < j.val from h)
  exact (shellInterval_disjoint t σ (show j.val < i.val from h)).symm

end FPP3
