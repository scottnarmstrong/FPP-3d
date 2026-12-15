module

public import FPP3.Braids.ConnectionTimes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exponential bound simultaneous over all connection increments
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

abbrev ConnectionEdges (n : ℕ) := ConnectionMesh n × ConnectionMesh (n+1)

noncomputable def connectionThreshold (ρ v : ℝ) (i : RationalStep) (n : ℕ) : ℝ :=
  (stepSize i)^ρ * (v + 16 * ((n:ℝ)+1))

def ConnectionLevel (X : RationalField) (ρ v : ℝ) (i : RationalStep) (n : ℕ)
    (F : ConnectionEdges n → BraidPair) : Prop :=
  ∀ k, |rationalCorrection i X (F k)| ≤ connectionThreshold ρ v i n

theorem connection_level_tail (h : ScaledModel ν ρ) (hi : stepSize i ≤ 1) (hv : 0 ≤ v)
    (n : ℕ) (F : ConnectionEdges n → BraidPair) :
    (ν : Measure RationalField).real {X | ¬ ConnectionLevel X ρ v i n F} ≤
      1250 * exp (-v) * ((1:ℝ)/2)^n := by
  let A (k : ConnectionEdges n) := {X |
    connectionThreshold ρ v i n ≤ |rationalCorrection i X (F k)|}
  have hh (k : ConnectionEdges n) : (ν : Measure RationalField).real (A k) ≤
      2 * exp (-(v + 16 * ((n:ℝ)+1))) :=
    h.point_tail hi (F k).1 (F k).2 (by positivity)
  have he := dyadic_entropy v 0 (n+1)
  simp only [Nat.cast_zero,zero_add,Nat.cast_succ,pow_zero,mul_one] at he
  refine (finite_failure_union (A := A) ?_ hh).trans ?_
  · intro X hX
    by_contra hn
    exact hX fun k => le_of_not_gt fun hu => hn (mem_iUnion.mpr ⟨k,hu.le⟩)
  · refine (mul_le_mul_of_nonneg_right (connection_mesh_bound n) (by positivity)).trans ?_
    have ht : 1 ≤ (2:ℝ)^(n+1) := one_le_pow₀ (by norm_num)
    refine (le_mul_of_one_le_left (by positivity) ht).trans ?_
    simp only [pow_zero,mul_one]
    exact he.trans (mul_le_mul_of_nonneg_left
      (pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ n)) (by positivity))

def ConnectionControl (X : RationalField) (ρ v W : ℝ) (hab : a < b) : Prop :=
  ∀ n : ℕ, ConnectionLevel X ρ v (leftConnection hab n) n
    (fun k => (connectionPoint W (n+1) k.2,connectionPoint W n k.1)) ∧
    ConnectionLevel X ρ v (rightConnection hab n) n
    (fun k => (connectionPoint W n k.1,connectionPoint W (n+1) k.2))

theorem connection_control_tail (h : ScaledModel ν ρ) (hab : a < b)
    (ht : (b:ℝ)-a ≤ 1) (hv : 0 ≤ v) (W : ℝ) :
    (ν : Measure RationalField).real {X | ¬ ConnectionControl X ρ v W hab} ≤
      5000 * exp (-v) := by
  let A (n : ℕ) (X : RationalField) := ConnectionLevel X ρ v (leftConnection hab n) n
    (fun k => (connectionPoint W (n+1) k.2,connectionPoint W n k.1))
  let D (n : ℕ) (X : RationalField) := ConnectionLevel X ρ v (rightConnection hab n) n
    (fun k => (connectionPoint W n k.1,connectionPoint W (n+1) k.2))
  have hs (n : ℕ) : ((b:ℝ)-a)*dyadicSize (n+1) ≤ 1 :=
    (mul_le_mul_of_nonneg_right ht (dyadicSize_pos _).le).trans
      ((one_mul _).trans_le (dyadicSize_le _))
  have hh (n : ℕ) : (ν : Measure RationalField).real {X | ¬ (A n X ∧ D n X)} ≤
      2500 * exp (-v) * ((1:ℝ)/2)^n := by
    refine (failure_pair (connection_level_tail h ((leftConnection_size hab n).trans_le
      (hs n)) hv n _) (connection_level_tail h ((rightConnection_size hab n).trans_le
      (hs n)) hv n _)).trans_eq (by ring)
  refine (measureReal_mono ?_).trans ((geometric_union_bound (by positivity) hh).trans_eq (by ring))
  intro X hX
  by_contra hn
  exact hX (fun n => Classical.byContradiction fun h' => hn (mem_iUnion.mpr ⟨n,h'⟩))

end FPP3
