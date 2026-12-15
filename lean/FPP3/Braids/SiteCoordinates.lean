module

public import FPP3.Braids.LocalField
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local time, space and path coordinates based at a site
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


def localTime (r t a : ℚ) := (a-t)/r

def worldTime (r t a : ℚ) := r*a+t

theorem localTime_strict (hr : 0 < r) (t : ℚ) : StrictMono (localTime r t) :=
  fun x y h => div_lt_div_of_pos_right (by linarith only [h] : x-t < y-t) hr

theorem worldTime_strict (hr : 0 < r) (t : ℚ) : StrictMono (worldTime r t) :=
  fun _ _ h => add_lt_add_left (mul_lt_mul_of_pos_left h hr) t

theorem localTime_world (hr : 0 < r) (t a : ℚ) : localTime r t (worldTime r t a) = a := by
  rw [localTime,worldTime,add_sub_cancel_right,mul_div_cancel_left₀ _ hr.ne']

theorem worldTime_local (hr : 0 < r) (t a : ℚ) : worldTime r t (localTime r t a) = a := by
  rw [worldTime,localTime,mul_div_cancel₀ _ hr.ne',sub_add_cancel]

theorem worldTime_mem (hr : 0 < r) (ht : s ∈ Icc (localTime r t a) (localTime r t b)) :
    worldTime r t s ∈ Icc a b := by
  have hh := (worldTime_strict hr t).monotone.mapsTo_Icc ht
  rwa [worldTime_local hr,worldTime_local hr] at hh

theorem localTime_mem (hr : 0 < r) (t : ℚ) (hs : s ∈ Icc a b) :
    localTime r t s ∈ Icc (localTime r t a) (localTime r t b) :=
  (localTime_strict hr t).monotone.mapsTo_Icc hs

noncomputable def localPoint (W : ℝ) (z x : BraidSpace) : BraidSpace :=
  W⁻¹ • (x-z)

noncomputable def worldPoint (W : ℝ) (z x : BraidSpace) : BraidSpace :=
  W • x + z

theorem localPoint_world (hW : 0 < W) (z x : BraidSpace) :
    localPoint W z (worldPoint W z x) = x := by
  rw [localPoint,worldPoint,add_sub_cancel_right,inv_smul_smul₀ hW.ne']

theorem worldPoint_local (hW : 0 < W) (z x : BraidSpace) :
    worldPoint W z (localPoint W z x) = x := by
  rw [worldPoint,localPoint,smul_inv_smul₀ hW.ne',sub_add_cancel]

theorem worldPoint_dist (hW : 0 < W) (z x y : BraidSpace) :
    dist (worldPoint W z x) (worldPoint W z y) = W * dist x y := by
  rw [worldPoint,worldPoint,dist_add_right,dist_eq_norm,← smul_sub,norm_smul,
    Real.norm_eq_abs,abs_of_pos hW,dist_eq_norm]

theorem localPoint_norm (hW : 0 < W) (z x : BraidSpace) :
    ‖localPoint W z x‖ = dist x z / W := by
  rw [localPoint,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hW),
    inv_mul_eq_div,dist_eq_norm]

noncomputable def localTrack (W : ℝ) (r t : ℚ) (z : BraidSpace)
    (w : RationalTrajectory) : RationalTrajectory :=
  fun s => localPoint W z (w (worldTime r t s))

noncomputable def worldTrack (W : ℝ) (r t : ℚ) (z : BraidSpace)
    (w : RationalTrajectory) : RationalTrajectory :=
  fun s => worldPoint W z (w (localTime r t s))

theorem localTrack_at (hr : 0 < r) (W : ℝ) (t : ℚ) (z : BraidSpace)
    (w : RationalTrajectory) (s : ℚ) :
    localTrack W r t z w (localTime r t s) = localPoint W z (w s) := by
  rw [localTrack,worldTime_local hr]

end FPP3
