module

public import FPP3.Braids.ProbableMark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging a marked event together with a failure at a larger cylinder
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
variable {H' W' : ℝ} {r' : ℚ} {D₁ A₁ : Set RationalField}
variable {E₁ E₂ : Set BraidSpace}


def probableJoint (ν : ProbabilityMeasure RationalField) (ℓ : ℝ) (p q : BraidSpace) (K B : ℝ)
    (r : ℚ) (W H c : ℝ) (A : Set RationalField) (y : MarkCenter) : Set RationalField :=
  probable (ν : Measure RationalField) (markExterior_le r W H y) c
    (A ∩ measuredMeeting ℓ p q K B r W y)

theorem measurableSet_probableJoint (ν : ProbabilityMeasure RationalField)
    (ℓ : ℝ) (p q : BraidSpace) (K B : ℝ) (r : ℚ) (W H c : ℝ) (hA : MeasurableSet A₁)
    (y : MarkCenter) :
    MeasurableSet[markExterior r W H y] (probableJoint ν ℓ p q K B r W H c A₁ y) :=
  measurableSet_probable _ _ _ (hA.inter (measurableSet_measuredMeeting _ _ _ _ _ _ _ _))

theorem probableJoint_count (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hK : 0 ≤ K) (hB : 0 ≤ B)
    (hr : 0 < r) (hW : 0 < W) (hc : 0 < c) (p q : BraidSpace)
    (hA : MeasurableSet A₁) (hD : MeasurableSet D₁)
    (hD' : ∀ y ∈ G, MeasurableSet[markExterior r W H y] D₁) :
    ∑ y ∈ G, (ν : Measure RationalField).real (D₁ ∩ probableJoint ν ℓ p q K B r W H c A₁ y) ≤
      markingCost B/c * (ν : Measure RationalField).real (D₁ ∩ A₁) := by
  rw [div_mul_eq_mul_div,le_div_iff₀ hc,mul_comm,Finset.mul_sum]
  refine le_trans ?_ (counted_events (hD.inter hA)
    (measurableSet_measuredMeeting ℓ p q K B r W) (marked_overlap hν hℓ hK hB hr hW p q G))
  refine Finset.sum_le_sum fun y hy => ?_
  rw [inter_assoc]
  exact probable_le _ (markExterior_le r W H y) c (hD' y hy)
    (hA.inter (measurableSet_measuredMeeting _ _ _ _ _ _ _ _))

theorem probableJoint_total (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hK : 0 ≤ K) (hB : 0 ≤ B)
    (hr : 0 < r) (hW : 0 < W) (hc : 0 < c) (p q : BraidSpace) (G : Finset MarkCenter)
    (H : ℝ) (hA : MeasurableSet A₁) :
    ∑ y ∈ G, (ν : Measure RationalField).real (probableJoint ν ℓ p q K B r W H c A₁ y) ≤
      markingCost B/c * (ν : Measure RationalField).real A₁ := by
  simpa only [univ_inter] using
    probableJoint_count (G:=G) (H:=H) hν hℓ hK hB hr hW hc p q hA MeasurableSet.univ
      (fun _ _ => MeasurableSet.univ)

end FPP3
