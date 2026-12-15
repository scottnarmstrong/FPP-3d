module

public import FPP3.Braids.MeasuredFreePair
public import FPP3.Braids.OptimizerMeasurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Borel tests for a disjoint pair and a wandering near optimizer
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
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}


def measuredSeparation (ℓ : ℝ) (p q : BraidSpace) (K : ℝ) (s : ℚ) : Set RationalField :=
  ⋃ n : ℕ, {X | ∃ w w', RegularTrack 0 1 w ∧ RegularTrack 0 1 w' ∧
    NearTest X ℓ p K w ∧ NearTest X ℓ q K w' ∧ RationalGraphGap 0 s 0 s (dyadicSize n) w w'}

def measuredOutlier (ℓ : ℝ) (p : BraidSpace) (K : ℝ) (s : ℚ) (z : BraidSpace) (R : ℝ) :
    Set RationalField :=
  ⋃ n : ℕ, {X | ∃ w, RegularTrack 0 1 w ∧ NearTest X ℓ p K w ∧ R+dyadicSize n ≤ dist (w s) z}

theorem measurableSet_measuredSeparation (ℓ : ℝ) (p q : BraidSpace) (K : ℝ) (s : ℚ) :
    MeasurableSet (measuredSeparation ℓ p q K s) := by
  refine MeasurableSet.iUnion fun n => ?_
  let U := RationalTrajectory × RationalTrajectory
  let J (X : RationalField) (w : U) :=
    NearTest X ℓ p K w.1 ∧ NearTest X ℓ q K w.2 ∧
      RationalGraphGap 0 s 0 s (dyadicSize n) w.1 w.2
  refine measurable_track_pair (J₁:=J) 0 1 fun L => ?_
  have h₁ := NearTest.observe ℓ p K continuous_fst L
  have h₂ := NearTest.observe ℓ q K continuous_snd L
  refine h₁.and (h₂.and ?_)
  exact CompactObservation.closed
    (T:=fun (_ : Unit) (w : U) => RationalGraphGap 0 s 0 s (dyadicSize n) w.1 w.2)
    ((rationalGraphGap_closed 0 s 0 s (dyadicSize n)).preimage continuous_snd)
    (show Measurable (fun _ : RationalField => ()) from measurable_const) L

theorem measurableSet_measuredOutlier (ℓ : ℝ) (p : BraidSpace) (K : ℝ) (s : ℚ)
    (z : BraidSpace) (R : ℝ) : MeasurableSet (measuredOutlier ℓ p K s z R) := by
  refine MeasurableSet.iUnion fun n => ?_
  let J (X : RationalField) (w : RationalTrajectory) :=
    NearTest X ℓ p K w ∧ R+dyadicSize n ≤ dist (w s) z
  refine measurable_track (J:=J) 0 1 fun L => (NearTest.observe ℓ p K continuous_id L).and ?_
  exact CompactObservation.closed
    (T:=fun (_ : Unit) (w : RationalTrajectory) => R+dyadicSize n ≤ dist (w s) z)
    (isClosed_le continuous_const (((continuous_apply s).comp continuous_snd).dist continuous_const))
    (show Measurable (fun _ : RationalField => ()) from measurable_const) L

end FPP3
