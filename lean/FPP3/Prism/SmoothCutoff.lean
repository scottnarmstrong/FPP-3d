module

public import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A lower cutoff with quadratic remainder

The maximum of v(x + 1) − v² / 4 − 3 / 4 over 0 ≤ v ≤ 1 is flat
below −1 and equals x above −1/2. Its tangent inequalities suffice
for the regularity of the prediction.
-/

@[expose] public section

namespace FPP3

noncomputable def cutSlope (x : ℝ) : ℝ := min 1 (max 0 (2 * (x + 1)))

noncomputable def cutValue (x : ℝ) : ℝ :=
  cutSlope x * (x + 1) - cutSlope x ^ 2 / 4 - 3 / 4

theorem cutSlope_bounds (x : ℝ) : 0 ≤ cutSlope x ∧ cutSlope x ≤ 1 :=
  ⟨le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩

private theorem cut_projection (x : ℝ) {v : ℝ} (hv : 0 ≤ v) (hv' : v ≤ 1) :
    (v - cutSlope x) * (x + 1 - cutSlope x / 2) ≤ 0 := by
  by_cases hx : x ≤ -1
  · have hs : cutSlope x = 0 := by
      rw [cutSlope, max_eq_left (by linarith), min_eq_right zero_le_one]
    rw [hs]
    exact mul_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith)
  by_cases hy : -(1 / 2) ≤ x
  · have hs : cutSlope x = 1 := by
      rw [cutSlope, min_eq_left ((show 1 ≤ 2 * (x+1) by linarith).trans (le_max_right _ _))]
    rw [hs]
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
  have hs : cutSlope x = 2 * (x + 1) := by
    rw [cutSlope, max_eq_right (by linarith), min_eq_right (by linarith)]
  rw [hs]
  linarith

theorem cut_tangent (x y : ℝ) :
    cutValue x + cutSlope x * (y - x) ≤ cutValue y ∧
    cutValue y ≤ cutValue x + cutSlope x * (y - x) + (y - x) ^ 2 := by
  have hx := cut_projection x (cutSlope_bounds y).1 (cutSlope_bounds y).2
  have hy := cut_projection y (cutSlope_bounds x).1 (cutSlope_bounds x).2
  unfold cutValue
  constructor
  · linarith only [hy, sq_nonneg (cutSlope x - cutSlope y)]
  · linarith only [hx, sq_nonneg (cutSlope y - cutSlope x - 2 * (y - x))]

theorem cutValue_upper {x : ℝ} (hx : -(1 / 2) ≤ x) : cutValue x = x := by
  have hs : cutSlope x = 1 := by
    rw [cutSlope, min_eq_left ((show 1 ≤ 2 * (x+1) by linarith).trans (le_max_right _ _))]
  rw [cutValue, hs]
  ring

theorem cutValue_lower {x : ℝ} (hx : x ≤ -1) : cutValue x = -(3 / 4) := by
  have hs : cutSlope x = 0 := by
    rw [cutSlope, max_eq_left (by linarith), min_eq_right zero_le_one]
  rw [cutValue, hs]
  ring

theorem cutValue_mono : Monotone cutValue := by
  intro x y h
  exact le_trans (le_add_of_nonneg_right
    (mul_nonneg (cutSlope_bounds x).1 (sub_nonneg.mpr h))) (cut_tangent x y).1

theorem cutValue_ge (x : ℝ) : -(3 / 4) ≤ cutValue x := by
  rcases le_total x (-1) with hx | hx
  · exact (cutValue_lower hx).ge
  exact (cutValue_lower le_rfl).ge.trans (cutValue_mono hx)

theorem cutValue_step (x y : ℝ) : cutValue y - cutValue x ≤ max 0 (y - x) := by
  by_cases h : x ≤ y
  · have hh := mul_le_mul_of_nonneg_right (cutSlope_bounds y).2 (sub_nonneg.mpr h)
    exact le_trans (by linarith only [hh, (cut_tangent y x).1]) (le_max_right _ _)
  exact (sub_nonpos.mpr (cutValue_mono (le_of_not_ge h))).trans (le_max_left _ _)

theorem cutValue_lipschitz (x y : ℝ) : |cutValue x - cutValue y| ≤ |x - y| := by
  rw [abs_sub_le_iff]
  exact ⟨(cutValue_step y x).trans (max_le (abs_nonneg _) (le_abs_self _)),
    (cutValue_step x y).trans (max_le (abs_nonneg _) (by rw [abs_sub_comm]; exact le_abs_self _))⟩

theorem continuous_cutValue : Continuous cutValue := by
  unfold cutValue cutSlope
  fun_prop

end FPP3
