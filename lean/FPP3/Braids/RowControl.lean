module

public import FPP3.Braids.RowPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A simultaneous logarithmic bound for the slab errors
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
variable {F G : Fin N → RationalField} {A : ℝ}

def StepControl (X : RationalField) (a b : ℚ) (A v : ℝ) : Prop :=
  ∀ m : ℕ, ∀ x y, ‖x‖ ≤ (2:ℝ)^m → ‖y‖ ≤ (2:ℝ)^m →
    |rationalError X a b x y| ≤ A * (v + 16 + 16*(m:ℝ))

def RowControl (τ : ℕ → ℚ) (F : Fin N → RationalField) (A v : ℝ) : Prop :=
  ∀ j, StepControl (F j) (τ j.val) (τ (j.val+1)) A v

theorem StepControl.closed (hab : a < b) (A v : ℝ) :
    IsClosed {X | StepControl X a b A v} := by
  unfold StepControl
  refine closed_all fun _ => closed_all fun x => closed_all fun y =>
    closed_all fun _ => closed_all fun _ => ?_
  exact isClosed_le ((rationalCost_continuous hab x y).sub continuous_const).abs continuous_const

theorem RowControl.closed (hτ : StrictMono τ) (N : ℕ) (A v : ℝ) :
    IsClosed {F : Fin N → RationalField | RowControl τ F A v} :=
  closed_all fun j => (StepControl.closed (hτ (Nat.lt_succ_self j.val)) A v).preimage
    (continuous_apply j : Continuous (fun F : Fin N → RationalField => F j))

theorem RationalInterpolation.step (h : RationalInterpolation X a ρ C v) (hab : a < b)
    (ht : (b:ℝ)-a ≤ 1) :
    StepControl X a b (interpolationFactor ρ C) v := by
  have he : b ≤ a+1 := by
    have hh : (b:ℝ) ≤ a+1 := by linarith
    exact_mod_cast hh
  intro m x y hx hy
  have hh := h m 0 a b le_rfl hab he (by simpa [dyadicSize] using ht) x y hx hy
  simpa only [enlargedBudget_eq,pow_zero,Nat.cast_zero,add_zero,mul_one] using hh

theorem StepControl.restrict (h : StepControl X a b A v) (hab : a < b) :
    StepControl (restrictRational a b X) a b A v := by
  intro m x y hx hy
  have hh := h m x y hx hy
  rw [rationalError,rationalCost_apply _ hab,restrictRational_eq (i := rationalStep a b hab)
    (a := (a:ℝ)) (b := (b:ℝ)) le_rfl le_rfl]
  rwa [rationalError,rationalCost_apply _ hab] at hh

theorem StepControl.linear (h : StepControl X a b A v) (hA : 0 ≤ A) (hv : 0 ≤ v)
    (x y : BraidSpace) : |rationalError X a b x y| ≤ A * (v+32) * (1+‖x‖+‖y‖) := by
  obtain ⟨m,hx,hy,hm⟩ := radius_rank x y
  refine (h m x y hx hy).trans ?_
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ hA
  linarith only [hm,mul_nonneg hv (norm_nonneg x),mul_nonneg hv (norm_nonneg y),
    norm_nonneg x,norm_nonneg y]

theorem StepControl.link_lower (h : StepControl X a b A v) (hab : a < b)
    (ht : (b:ℝ)-a ≤ 1) (hA : 0 ≤ A) (hv : 0 ≤ v)
    (hx : ‖w a‖ ≤ H) (hy : ‖w b‖ ≤ H) (ht' : 0 ≤ t) :
    t*‖w b‖ - t*‖w a‖ - (A*(v+32)*(1+2*H) + t^2/2) ≤ linkCost X w a b := by
  have hs : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have he := dist_triangle 0 (w a) (w b)
  rw [dist_zero_left,dist_zero_left] at he
  have hh := (abs_le.mp (h.linear hA hv (w a) (w b))).1
  rw [rationalError,rationalCost_apply _ hab] at hh
  rw [linkCost_strict _ _ hab]
  have hk : 0 ≤ A*(v+32) := by positivity
  linarith only [hh,kinetic_potential hs (w a) (w b) t,
    mul_le_mul_of_nonneg_right ht (sq_nonneg t),mul_le_mul_of_nonneg_left he ht',
    mul_le_mul_of_nonneg_left hx hk,mul_le_mul_of_nonneg_left hy hk]

end FPP3
