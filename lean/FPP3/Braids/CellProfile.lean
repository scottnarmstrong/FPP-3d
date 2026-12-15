module

public import FPP3.Braids.CellGeometry
public import FPP3.Braids.UniformBoxes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A two-cell estimate before rescaling the passage time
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C V : ℝ}
variable {X : Setting 2} {D : ℝ}

theorem cell_profile (h : CriticalRecords P F M L) (hs : 0 < s) (hs' : s ≤ 1)
    (hD : 1 ≤ D) (hA : 1 ≤ recordAmplitude M j)
    (hp : ProfileScale X (D*recordAmplitude M j) (criticalIndex j) (6*L j))
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hr : dist (recordPoint L M j t p) (recordPoint L M j u q) = r)
    (hd : r ∈ Icc (s*L j) (3*s*L j)) (hd' : 256 ≤ r)
    (hw : 256 * (√2 * (s^((2:ℝ)/3) * recordWidth M j (L j))) ≤ r) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (boxBudget 2 (3/10) b 2 * (D*recordAmplitude M j*r^(criticalIndex j))) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ x y, dist x p ≤ s^((2:ℝ)/3) → dist y q ≤ s^((2:ℝ)/3) →
        |X.passTime ω (recordPoint L M j t x) (recordPoint L M j u y) -
          dist (recordPoint L M j t x) (recordPoint L M j u y)| ≤ U ω := by
  have hl := critical_length_pos h j
  have hL : 2*r ≤ 6*L j := by
    linarith only [hd.2,mul_le_mul_of_nonneg_right hs' hl.le]
  have hw₀ := mul_nonneg (rpow_nonneg hs.le ((2:ℝ)/3)) (recordWidth_pos h.1 j hl).le
  have hχ := criticalIndex_bounds j
  obtain ⟨U,hU,hU',hh⟩ := uniform_small_boxes (by decide : 1 ≤ 2) hp hb'
    (one_le_mul_of_one_le_of_one_le hD hA) (by norm_num) hχ.1
    (by linarith only [hχ.2]) hd' hb (by norm_num) (cell_width_control h hs hs' hD hd.1)
    hL hr hw (fiberBox_rect _ hw₀) (fiberBox_rect _ hw₀)
    (fun _ hv => fiberBox_radius_two hw₀ hv) (fun _ hv => fiberBox_radius_two hw₀ hv)
  exact ⟨U,hU,hU',fun ω _ _ hx hy =>
    hh ω _ (recordPoint_cell h hx) _ (recordPoint_cell h hy)⟩

end FPP3
