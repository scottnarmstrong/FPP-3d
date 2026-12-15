module

public import FPP3.Braids.CellProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A scale-independent budget for the rescaled metric error
-/

@[expose] public section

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

noncomputable def cellBudget (b D : ℝ) : ℝ :=
  boxBudget 2 (3/10) b 2 * D * (2*3^((1:ℝ)/3))

theorem cellBudget_pos (hb : 0 ≤ b) (hD : 1 ≤ D) : 0 < cellBudget b D := by
  have hp := boxBudget_pos 2 (by norm_num : (0:ℝ) < 3/10) hb (by norm_num : (0:ℝ) ≤ 2)
  have hd := zero_lt_one.trans_le hD
  unfold cellBudget
  positivity

theorem cell_scale {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'}
    (h : CriticalRecords P F M L) (hb : 0 ≤ b)
    (hD : 1 ≤ D) (hr : 0 < r) (he : recordScale M j r ≤ (2*3^((1:ℝ)/3))*s^((1:ℝ)/3)*recordScale M j (L j))
    {U : Ω' → ℝ} (hU : IsOs P' 1 (boxBudget 2 (3/10) b 2 * (D*recordAmplitude M j*r^(criticalIndex j))) U) :
    IsOs P' 1 (cellBudget b D * s^((1:ℝ)/3))
      (fun ω => (recordScale M j (L j))⁻¹ * U ω) := by
  have hq := recordScale_pos h.1 j (critical_length_pos h j)
  have hv := (isOs_mul_iff (inv_pos.mpr hq)).mpr hU
  have hp := boxBudget_pos 2 (by norm_num : (0:ℝ) < 3/10) hb (by norm_num : (0:ℝ) ≤ 2)
  have hd := zero_lt_one.trans_le hD
  have ha := recordAmplitude_pos h.1 j
  refine hv.mono_scale zero_le_one (by positivity) ?_
  rw [inv_mul_eq_div,div_le_iff₀ hq,cellBudget]
  unfold recordScale at he ⊢
  linarith only [mul_le_mul_of_nonneg_left he (mul_pos hp hd).le]

theorem cell_metric_estimate (h : CriticalRecords P F M L) (hs : 0 < s) (hs' : s ≤ 1)
    (hD : 1 ≤ D) (hA : 1 ≤ recordAmplitude M j)
    (hp : ProfileScale X (D*recordAmplitude M j) (criticalIndex j) (6*L j))
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hr : dist (recordPoint L M j t p) (recordPoint L M j u q) = r)
    (hd : r ∈ Icc (s*L j) (3*s*L j)) (hd' : 256 ≤ r)
    (hw : 256 * (√2 * (s^((2:ℝ)/3) * recordWidth M j (L j))) ≤ r)
    (he : recordScale M j r ≤ (2*3^((1:ℝ)/3))*s^((1:ℝ)/3)*recordScale M j (L j)) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (cellBudget b D * s^((1:ℝ)/3)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ x y, dist x p ≤ s^((2:ℝ)/3) → dist y q ≤ s^((2:ℝ)/3) →
        |(X.passTime ω (recordPoint L M j t x) (recordPoint L M j u y) -
          dist (recordPoint L M j t x) (recordPoint L M j u y)) / recordScale M j (L j)| ≤ U ω := by
  obtain ⟨U,hU,hU',hh⟩ := cell_profile h hs hs' hD hA hp hb hb' hr hd hd' hw
  have hq := recordScale_pos h.1 j (critical_length_pos h j)
  refine ⟨_,cell_scale h hb hD (by linarith only [hd']) he hU,
    (fun ω => mul_nonneg (inv_nonneg.mpr hq.le) (hU' ω)),?_⟩
  intro ω x y hx hy
  rw [abs_div,abs_of_pos hq,inv_mul_eq_div]
  exact div_le_div_of_nonneg_right (hh ω x y hx hy) hq.le

end FPP3
