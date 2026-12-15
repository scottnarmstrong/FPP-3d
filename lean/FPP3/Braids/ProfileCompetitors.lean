module

public import FPP3.Braids.BoundaryProfiles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Action lower bounds including both boundary times
-/

public section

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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}


theorem action_self_nonneg (hw : ActionLe X w (Icc a a) a a D) : 0 ≤ D :=
  hw [] ⟨left_mem_Icc.mpr le_rfl,rfl⟩

theorem action_self_zero (X : RationalField) (a : ℚ) (w : RationalTrajectory) :
    ActionLe X w (Icc a a) a a 0 := by
  intro L hL
  rw [partition_self hL,partitionCost]

theorem arrivalPrice_attained (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (p x : BraidSpace) (ht : 0 < a) :
    IsLeast (Set.range fun y => X (rationalStep 0 a ht) (y,x) + startPenalty ℓ p y)
      (arrivalPrice X ℓ p a x) := by
  rw [arrivalPrice,dite_eq_left ht]
  exact flat_attained (arrivalField_coercive hX hℓ p) _ _

theorem departurePrice_attained (hX : GlobalEnvelope X) (x : BraidSpace) (ht : a < 1) :
    IsLeast (Set.range fun y => X (rationalStep a 1 ht) (x,y)) (departurePrice X a x) := by
  rw [departurePrice,dite_eq_left ht]
  exact flat_attained hX.coercive _ _

theorem arrivalPrice_competitor (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (p : BraidSpace)
    (ht : 0 ≤ a) (hw : ActionLe X w (Icc 0 a) 0 a D) :
    arrivalPrice X ℓ p a (w a) ≤ D+initialPrice ℓ p w := by
  rcases ht.eq_or_lt with rfl|ht
  · rw [arrivalPrice_zero]
    exact le_add_of_nonneg_left (action_self_nonneg hw)
  refine ((arrivalPrice_attained hX hℓ p _ ht).2 ⟨w 0,rfl⟩).trans ?_
  exact add_le_add (actionLe_link hw (left_mem_Icc.mpr ht.le)
    (right_mem_Icc.mpr ht.le) ht) le_rfl

theorem departurePrice_competitor (hX : GlobalEnvelope X) (ht : a ≤ 1)
    (hw : ActionLe X w (Icc a 1) a 1 D) : departurePrice X a (w a) ≤ D := by
  rcases ht.eq_or_lt with rfl|ht
  · rw [departurePrice_one]
    exact action_self_nonneg hw
  exact ((departurePrice_attained hX _ ht).2 ⟨w 1,rfl⟩).trans
    (actionLe_link hw (left_mem_Icc.mpr ht.le) (right_mem_Icc.mpr ht.le) ht)

end FPP3
