module

public import FPP3.Braids.CellDistances
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cell radius is admissible at every separation in the window
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}

theorem cell_width_control (h : CriticalRecords P F M L) (hs : 0 < s) (hs' : s ≤ 1)
    {D : ℝ} (hD : 1 ≤ D) (hr : s*L j ≤ r) :
    (√2 * (s^((2:ℝ)/3) * recordWidth M j (L j)))^2 ≤ 2*r*(D*recordAmplitude M j*r^(criticalIndex j)) := by
  have hl := critical_length_pos h j
  have hn := mul_pos hs hl
  have ha := recordAmplitude_pos h.1 j
  have hq := recordScale_pos h.1 j hn
  have h₀ := pow_le_pow_left₀
    (mul_nonneg (rpow_nonneg hs.le ((2:ℝ)/3)) (recordWidth_pos h.1 j hl).le)
    (cell_width_lower h hs hs' j) 2
  rw [recordWidth_square h.1 j hn] at h₀
  have h₁ : recordScale M j (s*L j) ≤ D*recordAmplitude M j*r^(criticalIndex j) :=
    mul_le_mul (le_mul_of_one_le_left ha.le hD)
      (rpow_le_rpow hn.le hr (criticalIndex_pos j).le) (by positivity)
      (mul_nonneg (zero_le_one.trans hD) ha.le)
  have hh := h₀.trans (mul_le_mul hr h₁ hq.le (hn.le.trans hr))
  rw [mul_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 2),mul_assoc 2 r]
  exact mul_le_mul_of_nonneg_left hh (by norm_num)

theorem fiberBox_radius_two {v p : Pt 2} {w : ℝ} (hw : 0 ≤ w) (hv : v ∈ fiberBox p w) :
    dist v p ≤ √2*w := by
  simpa only [Nat.cast_ofNat] using fiberBox_radius hw hv

theorem recordPoint_cell (h : CriticalRecords P F M L)
    (hx : dist x p ≤ s^((2:ℝ)/3)) :
    recordPoint L M j t x ∈ fiberBox (recordPoint L M j t p) (s^((2:ℝ)/3) * recordWidth M j (L j)) :=
  braidPoint_fiberBox (recordWidth_pos h.1 j (critical_length_pos h j)).le _ _ hx

end FPP3
