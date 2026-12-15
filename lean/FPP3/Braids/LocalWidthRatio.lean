module

public import FPP3.Braids.LocalUnits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single bound for the increase of a spatial unit
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}


theorem localWidth_div_sq (hν : MomentLimit ν) (hu : 0 < u) (hu' : u ≤ 1)
    (hd : 0 < d) (hd' : d ≤ 1) :
    (localWidth ν u / localWidth ν d)^2 =
      (u/d) * (localGauge ν u / localGauge ν d) := by
  rw [div_pow,localWidth_sq hν hu hu',localWidth_sq hν hd hd',div_mul_div_comm]

theorem localWidth_large (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hd : 0 < d) (hdu : d ≤ u) (hu : u ≤ 1) :
    localWidth ν u / localWidth ν d ≤ K * (u/d) := by
  have hp := hd.trans_le hdu
  have he := (one_le_div hd).mpr hdu
  have hK' := zero_le_one.trans hK
  have h₁ := localGauge_large hν hg hd hdu hu
  have h₂ : (u/d)^((11:ℝ)/20) ≤ u/d :=
    (Real.rpow_le_rpow_of_exponent_le he (by norm_num : (11:ℝ)/20 ≤ 1)).trans_eq (Real.rpow_one _)
  have h₃ : K ≤ K^2 := by nlinarith only [hK]
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [localWidth_div_sq hν hp hu hd (hdu.trans hu)]
  exact (mul_le_mul_of_nonneg_left (h₁.trans (mul_le_mul h₃ h₂
    (by positivity) (sq_nonneg _))) (by positivity : 0 ≤ u/d)).trans_eq (by ring)

theorem localWidth_ratio (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hu : 0 < u) (hu' : u ≤ 1) (hd : 0 < d) (hd' : d ≤ 1) :
    localWidth ν u / localWidth ν d ≤ K * max 1 (d/u)⁻¹ := by
  rw [inv_div]
  rcases le_total d u with he | he
  · exact (localWidth_large hν hg hK hd he hu').trans
      (mul_le_mul_of_nonneg_left (le_max_right _ _) (zero_le_one.trans hK))
  exact ((div_le_one (localWidth_pos hν hd hd')).mpr (localWidth_mono hν hu he hd')).trans
    (one_le_mul_of_one_le_of_one_le hK (le_max_left _ _))

theorem shell_duration_ratio (hA : 0 < A) (hu : 0 ≤ u) (hu' : u ≤ A) :
    u / A ≤ max 1 A⁻¹ * min 1 u := by
  rcases le_total 1 u with he | he
  · rw [min_eq_left he,mul_one]
    exact ((div_le_one hA).mpr hu').trans (le_max_left _ _)
  rw [min_eq_right he,← inv_mul_eq_div]
  exact mul_le_mul_of_nonneg_right (le_max_right _ _) hu

end FPP3
