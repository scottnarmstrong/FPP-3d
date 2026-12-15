module

public import FPP3.Braids.ConnectionMesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two dyadic sequences approaching opposite ends of a connection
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

def gapTime (a b : ℚ) (n : ℕ) : ℚ := (b-a)/(2:ℚ)^n

def approachLeft (a b : ℚ) (n : ℕ) : ℚ := a + gapTime a b n

def approachRight (a b : ℚ) (n : ℕ) : ℚ := b - gapTime a b n

theorem gapTime_pos (hab : a < b) (n : ℕ) : 0 < gapTime a b n :=
  div_pos (sub_pos.mpr hab) (by positivity)

theorem gapTime_step (a b : ℚ) (n : ℕ) :
    gapTime a b n - gapTime a b (n+1) = gapTime a b (n+1) := by
  rw [gapTime,gapTime,pow_succ]
  field_simp
  ring

theorem gapTime_cast (a b : ℚ) (n : ℕ) : (gapTime a b n:ℝ) = ((b:ℝ)-a)*dyadicSize n := by
  simp [gapTime,dyadicSize,div_eq_mul_inv]

theorem approachLeft_zero (a b : ℚ) : approachLeft a b 0 = b := by
  unfold approachLeft gapTime
  rw [pow_zero,div_one]
  ring

theorem approachRight_zero (a b : ℚ) : approachRight a b 0 = a := by
  unfold approachRight gapTime
  rw [pow_zero,div_one]
  ring

theorem approachLeft_step (hab : a < b) (n : ℕ) :
    approachLeft a b (n+1) < approachLeft a b n := by
  unfold approachLeft
  linarith only [gapTime_step a b n,gapTime_pos hab (n+1)]

theorem approachRight_step (hab : a < b) (n : ℕ) :
    approachRight a b n < approachRight a b (n+1) := by
  unfold approachRight
  linarith only [gapTime_step a b n,gapTime_pos hab (n+1)]

theorem approachLeft_mem (hab : a < b) (n : ℕ) : approachLeft a b n ∈ Ioc a b := by
  refine ⟨lt_add_of_pos_right _ (gapTime_pos hab n),?_⟩
  have he : Antitone (approachLeft a b) := (strictAnti_nat_of_succ_lt (approachLeft_step hab)).antitone
  exact (he (Nat.zero_le n)).trans_eq (approachLeft_zero _ _)

theorem approachRight_mem (hab : a < b) (n : ℕ) : approachRight a b n ∈ Ico a b := by
  refine ⟨?_,sub_lt_self _ (gapTime_pos hab n)⟩
  have he : Monotone (approachRight a b) := (strictMono_nat_of_lt_succ (approachRight_step hab)).monotone
  exact (approachRight_zero a b).symm.trans_le (he (Nat.zero_le n))

def leftConnection (hab : a < b) (n : ℕ) : RationalStep :=
  rationalStep _ _ (approachLeft_step hab n)

def rightConnection (hab : a < b) (n : ℕ) : RationalStep :=
  rationalStep _ _ (approachRight_step hab n)

theorem leftConnection_size (hab : a < b) (n : ℕ) :
    stepSize (leftConnection hab n) = ((b:ℝ)-a)*dyadicSize (n+1) := by
  rw [← gapTime_cast]
  change ((a + gapTime a b n:ℚ):ℝ) - ((a + gapTime a b (n+1):ℚ):ℝ) = _
  rw [← Rat.cast_sub,add_sub_add_left_eq_sub,gapTime_step]

theorem rightConnection_size (hab : a < b) (n : ℕ) :
    stepSize (rightConnection hab n) = ((b:ℝ)-a)*dyadicSize (n+1) := by
  rw [← gapTime_cast]
  change ((b - gapTime a b (n+1):ℚ):ℝ) - ((b - gapTime a b n:ℚ):ℝ) = _
  rw [← Rat.cast_sub,sub_sub_sub_cancel_left,gapTime_step]

end FPP3
