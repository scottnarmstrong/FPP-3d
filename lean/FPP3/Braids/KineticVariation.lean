module

public import FPP3.Braids.KineticWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Endpoint and duration variation of a kinetic cost
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {η v t' u' : ℝ} {D : BraidCost}

noncomputable def kineticSlope (H r : ℝ) : ℝ := 2*H/r + 2*H^2/r^2

theorem kineticSlope_nonneg (hH : 0 ≤ H) (hr : 0 < r) : 0 ≤ kineticSlope H r := by
  unfold kineticSlope
  positivity

theorem dist_sq_variation (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) (hz : ‖z‖ ≤ H)
    (hxy : dist x y ≤ η) :
    |dist x z ^ 2 - dist y z ^ 2| ≤ η * (4*H) := by
  have h₁ : dist x z ≤ H+H := by
    rw [dist_eq_norm]
    exact (norm_sub_le _ _).trans (add_le_add hx hz)
  have h₂ : dist y z ≤ H+H := by
    rw [dist_eq_norm]
    exact (norm_sub_le _ _).trans (add_le_add hy hz)
  rw [sq_sub_sq,abs_mul,abs_of_nonneg (add_nonneg dist_nonneg dist_nonneg),mul_comm]
  exact mul_le_mul ((abs_dist_sub_le x y z).trans hxy) (by linarith only [h₁,h₂])
    (add_nonneg dist_nonneg dist_nonneg) (dist_nonneg.trans hxy)

theorem kinetic_variation (hr : 0 < r) (ha : r ≤ a) (hb : r ≤ b)
    (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) (hz : ‖z‖ ≤ H)
    (hd : |a-b| ≤ η) (hxy : dist x y ≤ η) :
    |kinetic a x z - kinetic b y z| ≤ kineticSlope H r*η := by
  have ha₀ := hr.trans_le ha
  have hb₀ := hr.trans_le hb
  have hη := dist_nonneg.trans hxy
  have hH := (norm_nonneg _).trans hx
  have h₁ : |kinetic a x z - kinetic a y z| ≤ (2*H/r)*η := by
    rw [kinetic,kinetic,← sub_div,abs_div,abs_of_pos (by positivity : 0 < 2*a)]
    refine (div_le_div₀ (by positivity) (dist_sq_variation hx hy hz hxy)
      (by positivity : 0 < 2*r) (by linarith only [ha])).trans_eq ?_
    ring
  have h₂ : |kinetic a y z - kinetic b y z| ≤ (2*H^2/r^2)*η := by
    have he : kinetic a y z - kinetic b y z = kinetic b y z * (b-a) / a := by
      unfold kinetic
      field_simp
    rw [he,abs_div,abs_mul,abs_of_pos ha₀,abs_of_nonneg (kinetic_nonneg hb₀ y z),abs_sub_comm]
    refine (div_le_div₀ (by positivity)
      (mul_le_mul (kinetic_window hr hb hy hz) hd (abs_nonneg _) (by positivity))
      hr ha).trans_eq ?_
    ring
  have ht := abs_sub_le (kinetic a x z) (kinetic a y z) (kinetic b y z)
  rw [kineticSlope,add_mul]
  exact ht.trans (add_le_add h₁ h₂)

end FPP3
