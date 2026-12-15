module

public import FPP3.Braids.MotionBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A dyadic midpoint inequality from the kinetic excess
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
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem kinetic_midpoint_distance (ht : 0 < t) (hs : 2*t ≤ s) (hv : 0 ≤ v)
    (h : kinetic t x y + kinetic t y z ≤ kinetic (2*t) x z + 3*s*v^2) :
    dist x y ≤ dist x z / 2 + 2*s*v := by
  have ha : |dist x y-dist x z| ≤ dist y z := by
    refine abs_le.mpr ⟨?_,?_⟩
    · linarith only [dist_triangle x y z]
    linarith only [dist_triangle x z y,dist_comm z y]
  have hb := pow_le_pow_left₀ (abs_nonneg _) ha 2
  rw [sq_abs] at hb
  have hc : 2*dist x y^2+2*dist y z^2 ≤ dist x z^2 + 12*t*s*v^2 := by
    unfold kinetic at h
    field_simp at h
    linarith only [h]
  have hd := mul_le_mul_of_nonneg_right hs (show 0 ≤ s*v^2 by
    exact mul_nonneg (by linarith only [ht,hs]) (sq_nonneg _))
  have he : (2*dist x y - dist x z)^2 ≤ (4*s*v)^2 := by
    linarith only [hb,hc,hd,sq_nonneg (s*v)]
  have hs' : 0 ≤ s := by linarith only [ht,hs]
  have hh : 2*dist x y - dist x z ≤ 4*s*v :=
    le_of_sq_le_sq he (by positivity)
  linarith only [hh]

theorem kinetic_midpoint_reverse (ht : 0 < t) (hs : 2*t ≤ s) (hv : 0 ≤ v)
    (h : kinetic t x y + kinetic t y z ≤ kinetic (2*t) x z + 3*s*v^2) :
    dist z y ≤ dist z x / 2 + 2*s*v := by
  refine kinetic_midpoint_distance ht hs hv ?_
  unfold kinetic at h ⊢
  rwa [dist_comm z y,dist_comm y x,dist_comm z x,add_comm
    (dist y z ^ 2 / (2*t))]

end FPP3
