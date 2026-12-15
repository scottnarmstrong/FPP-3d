module

public import FPP3.Braids.LinearEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A linear velocity test for joining two correction bounds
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

theorem kinetic_potential (hs : 0 < s) (x y : BraidSpace) (u : ℝ) :
    u*dist x y - s*u^2/2 ≤ kinetic s x y := by
  rw [kinetic,le_div_iff₀ (by positivity)]
  nlinarith only [sq_nonneg (dist x y - s*u)]

theorem kinetic_potential_eq (hs : 0 < s) (x y : BraidSpace) :
    dist x y / s * dist x y - s*(dist x y / s)^2/2 = kinetic s x y := by
  unfold kinetic
  field_simp
  ring

theorem kinetic_intermediate (hs : 0 < s) (ht : 0 < t) (hK : 0 ≤ K)
    (x y z : BraidSpace) :
    kinetic (s+t) x y + 2*K*‖z‖ ≤ kinetic s x z + kinetic t z y +
      2*K*(2*‖x‖+‖y‖) + 2*s*K^2 := by
  let u := dist x y / (s+t)
  have hu : 0 ≤ u := by unfold u; positivity
  have he : u * dist x y - (s+t)*u^2/2 = kinetic (s+t) x y :=
    kinetic_potential_eq (add_pos hs ht) _ _
  have hx := kinetic_potential hs x z (u+2*K)
  have hy := kinetic_potential ht z y u
  have hd := mul_le_mul_of_nonneg_left (dist_triangle x z y) hu
  have hn := dist_triangle 0 x z
  rw [dist_zero_left,dist_zero_left] at hn
  have hh := mul_le_mul_of_nonneg_left hn hK
  have h₁ : s*u ≤ ‖x‖+‖y‖ := by
    refine le_trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right ht.le) hu) ?_
    dsimp only [u]
    rw [mul_div_cancel₀ _ (add_pos hs ht).ne']
    exact dist_le_norm_add_norm x y
  have h₂ := mul_le_mul_of_nonneg_left h₁ hK
  linarith only [he,hx,hy,hd,hh,h₂]

theorem join_correction_lower (hs : 0 < s) (ht : 0 < t) (hst : s+t ≤ H) (hK : 0 ≤ K)
    (hx : kinetic s x z - K*(1+‖x‖+‖z‖) ≤ B)
    (hy : kinetic t z y - K*(1+‖z‖+‖y‖) ≤ D) :
    kinetic (s+t) x y - (6*K+2*H*K^2)*(1+‖x‖+‖y‖) ≤ B+D := by
  have he := kinetic_intermediate hs ht hK x y z
  have hh := mul_le_mul_of_nonneg_right ((le_add_of_nonneg_right ht.le).trans hst) (sq_nonneg K)
  have hH := (add_pos hs ht).trans_le hst
  have h₁ : 0 ≤ H*K^2*(‖x‖+‖y‖) := by positivity
  have h₂ : 0 ≤ K*‖x‖ := by positivity
  have h₃ : 0 ≤ K*‖y‖ := by positivity
  linarith only [hx,hy,he,hh,hK,h₁,h₂,h₃]

end FPP3
