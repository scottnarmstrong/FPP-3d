module

public import FPP3.Track.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pulling the unit interpolation bound back to the original coordinates
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}

variable {X Y : RationalField} {p q x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem track_window_of_interpolation (hρ : 0 < ρ) (hC : 0 ≤ C)
    (hK : interpolationFactor ρ C ≤ K) (hR : 0 < R) (hn : R ≤ (2:ℝ)^n)
    (hv : 0 ≤ v) (hL : 2*K * (v + 32 + 16*n) = L)
    (hu : 0 < u) (hB : 1 ≤ B) (hQ : Q = 2*(u:ℝ)^((50:ℝ)/1099))
    (hU : B^2 = (u:ℝ)*Q)
    (h : RationalInterpolation (boxField hu B Q o z X) 0 ρ C v) :
    TrackWindow X o u z R L := by
  have hb₀ : 0 < B := by linarith
  have hu₀ : 0 < (u:ℝ) := by exact_mod_cast hu
  have hQ₀ : 0 < Q := by rw [hQ]; positivity
  have hK₀ := (interpolationFactor_nonneg hρ hC).trans hK
  intro a b ha hab hb x y
  obtain ⟨ha',hb'⟩ := localTime_in_step hu ha hb
  rw [boxField_error hu hb₀ hQ₀ hU o z X hab]
  refine (mul_le_mul_of_nonneg_right
    (track_interpolation hρ hC hK hR hn hv h ha' (localTime_strict hu o hab) hb' _ _) hQ₀.le).trans ?_
  rw [mul_right_comm _ _ Q,localPoint_norm hb₀,localPoint_norm hb₀,hQ,← hL]
  have he : K * (v + 32 + 16 * ↑n) * (2 * (u : ℝ) ^ ((50 : ℝ) / 1099)) =
      2 * K * (v + 32 + 16 * ↑n) * (u : ℝ) ^ ((50 : ℝ) / 1099) := by ring
  rw [he]
  refine mul_le_mul_of_nonneg_left (add_le_add le_rfl
    (div_le_div_of_nonneg_right (add_le_add ?_ ?_) hR.le)) (by positivity)
  · exact div_le_self dist_nonneg hB
  exact div_le_self dist_nonneg hB

theorem track_scale_ge (ρ : ℝ) (hu : 1 ≤ (u:ℝ)) :
    1 ≤ √((u:ℝ)*slowBudget ρ (u:ℝ)) := by
  rw [slowBudget_long ρ hu,Real.one_le_sqrt]
  exact one_le_mul_of_one_le_of_one_le hu
    (one_le_mul_of_one_le_of_one_le (by norm_num) (Real.one_le_rpow hu (by norm_num)))

end FPP3
